import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part34

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

opaque theActualOuterSectorsReassembleCopiesOfTheExactEarlierBalancedRow (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))) _v5_copies)
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))
    _v5_copies)) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))))) _v5_copies)))
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies))
    :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))) _v5_copies)
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))
    _v5_copies)) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))))) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))) _v5_copies)
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))
    _v5_copies)) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))))) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))) _v5_copies)
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))
    _v5_copies)) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))))) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies) (packedCopies _v1_K _v2_ring
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))) _v5_copies) (packedCopies _v1_K _v2_ring
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (liftTheActualRestrictionThroughCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies
    (theRecoveredShortKernelHasItsExactEarlierCycle1 _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor))
    (liftTheActualRestrictionThroughCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))))
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies
    (theRecoveredShortKernelHasItsExactEarlierCycle2 _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)))
    (liftTheActualRestrictionThroughCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))))
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies
    (theRecoveredShortKernelHasItsExactEarlierCycle3 _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))
    _v5_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))))) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))) _v5_copies) (packedCopies _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (liftTheActualRestrictionThroughCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))) (packedBalancedFirstCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies (theRecoveredShortKernelHasItsExactEarlierCycle4 _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor)) (liftTheActualRestrictionThroughCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor)))
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies
    (theRecoveredShortKernelHasItsExactEarlierCycle5 _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)))
    (liftTheActualRestrictionThroughCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shortSecondPredecessor))))) (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies (theRecoveredShortKernelHasItsExactEarlierCycle6 _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle
    _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle
    _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor)) _v5_copies)) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor))) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor)) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor)) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor)) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies)) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))) (theActualPackedCopiesTransposeTheirRepeatedFactorProductBack _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))) (theActualPackedCopiesTransposeTheirRepeatedFactorProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle
    _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor)) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies)) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle
    _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)
    _v5_copies)) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies) (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle
    _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))) (theActualPackedCopiesTransposeTheirRepeatedFactorProductBack _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))) (theActualPackedCopiesTransposeTheirRepeatedFactorProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor) _v5_copies))) (theActualPackedCopiesTransposeTheirRepeatedFactorProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shortSecondPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor) (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_shortSecondPredecessor _v3_firstPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v4_shortSecondPredecessor
    _v3_firstPredecessor)) _v5_copies)))

opaque theFiveActualTriplingFactorColumnsHaveTheirCombinedRestriction (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_source1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_source2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_source3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_source4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_source5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v8_target1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v9_target2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v10_target3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v11_target4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v12_target5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v13_restriction1 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v3_source1 _v8_target1)) (_v14_restriction2 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v4_source2 _v9_target2)) (_v15_restriction3 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v5_source3 _v10_target3)) (_v16_restriction4 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v6_source4 _v11_target4)) (_v17_restriction5 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v7_source5 _v12_target5)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_source1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_source2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_source3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_source4
    _v7_source5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_target1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_target2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v10_target3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_target4 _v12_target5))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K _v2_ring
    _v3_source1 _v8_target1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_source2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_source3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_source4 _v7_source5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v9_target2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v10_target3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v11_target4
    _v12_target5))) _v13_restriction1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v4_source2 _v9_target2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_source3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_source4
    _v7_source5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_target3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_target4 _v12_target5)) _v14_restriction2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_source3 _v10_target3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_source4
    _v7_source5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_target4 _v12_target5) _v15_restriction3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v6_source4 _v11_target4 _v7_source5 _v12_target5 _v16_restriction4 _v17_restriction5))))

opaque theSixChargeOutputsCollectTheirFiveExactFactorColumns (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_left1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_left2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_left3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_left4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_left5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v8_right1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v9_right2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v10_right3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v11_right4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v12_right5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_left2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_right1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_right2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_right4 _v12_right5))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_left1 _v8_right1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_left2 _v9_right2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_left3 _v10_right3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v7_left5 _v12_right5)))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_left2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_right1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_right2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_right4 _v12_right5))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_left1 _v8_right1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_left2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_left3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v7_left5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_right2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_right4 _v12_right5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left1
    _v8_right1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_left2
    _v9_right2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    _v10_right3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_left5 _v12_right5))))) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring _v3_left1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_left2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5))) _v8_right1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_right2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_right4 _v12_right5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_left1 _v8_right1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v3_left1 _v8_right1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_left2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_right2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_right4 _v12_right5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_left2 _v9_right2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_left3 _v10_right3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v7_left5 _v12_right5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_left1 _v8_right1))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_left2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_right2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_right4 _v12_right5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_left2 _v9_right2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_left3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v7_left5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_right4 _v12_right5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_left2
    _v9_right2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    _v10_right3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_left5 _v12_right5)))) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring _v4_left2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5)) _v9_right2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_right4 _v12_right5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_left2 _v9_right2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_left2 _v9_right2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_right4 _v12_right5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_left3 _v10_right3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v7_left5 _v12_right5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_left2 _v9_right2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_right4 _v12_right5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_left3 _v10_right3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v7_left5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_right4 _v12_right5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_left3
    _v10_right3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_left5 _v12_right5))) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring _v5_left3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5) _v10_right3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_right4 _v12_right5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_left3 _v10_right3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_left3 _v10_right3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_right4 _v12_right5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v7_left5 _v12_right5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_left3 _v10_right3))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v7_left5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_right4 _v12_right5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v7_left5 _v12_right5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_left4
    _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_left5 _v12_right5)) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring _v6_left4 _v7_left5 _v11_right4
    _v12_right5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v11_right4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_left4 _v11_right4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_left5
    _v12_right5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_left5 _v12_right5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_left4 _v11_right4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_left5 _v12_right5))))))))))

opaque theLiveSixByFiveTriplingFactorGridReassemblesItsColumns (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_row1column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_row1column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_row1column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_row1column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_row1column5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v8_row2column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v9_row2column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v10_row2column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v11_row2column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v12_row2column5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v13_row3column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v14_row3column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v15_row3column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v16_row3column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v17_row3column5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v18_row4column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v19_row4column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v20_row4column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v21_row4column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v22_row4column5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v23_row5column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v24_row5column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v25_row5column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v26_row5column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v27_row5column5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v28_row6column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v29_row6column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v30_row6column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v31_row6column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v32_row6column5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v13_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v15_row3column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row3column4 _v17_row3column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v28_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v29_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v30_row6column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v31_row6column4 _v32_row6column5))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1) _v13_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1) _v28_row6column1))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2) _v14_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2) _v29_row6column2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3) _v15_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3) _v30_row6column3))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4) _v16_row3column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4) _v31_row6column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5) _v17_row3column5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5) _v32_row6column5))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v13_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v15_row3column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row3column4 _v17_row3column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v28_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v29_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v30_row6column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v31_row6column4 _v32_row6column5))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1) _v13_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2) _v14_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3) _v15_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4) _v16_row3column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5) _v17_row3column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1) _v28_row6column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2) _v29_row6column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3) _v30_row6column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4) _v31_row6column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5) _v32_row6column5))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1) _v13_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1) _v28_row6column1))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2) _v14_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2) _v29_row6column2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3) _v15_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3) _v30_row6column3))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4) _v16_row3column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4) _v31_row6column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5) _v17_row3column5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5) _v32_row6column5))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v13_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v15_row3column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row3column4 _v17_row3column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1) _v13_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2) _v14_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3) _v15_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4) _v16_row3column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5) _v17_row3column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v28_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v29_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v30_row6column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v31_row6column4 _v32_row6column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1) _v28_row6column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2) _v29_row6column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3) _v30_row6column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4) _v31_row6column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5) _v32_row6column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v13_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v15_row3column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row3column4 _v17_row3column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v13_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v15_row3column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row3column4 _v17_row3column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1) _v13_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2) _v14_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3) _v15_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4) _v16_row3column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5) _v17_row3column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v13_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v15_row3column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row3column4 _v17_row3column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v13_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v15_row3column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row3column4 _v17_row3column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v7_row1column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v10_row2column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row2column4 _v12_row2column5)))))) (theSixChargeOutputsCollectTheirFiveExactFactorColumns _v1_K _v2_ring _v3_row1column1
    _v4_row1column2 _v5_row1column3 _v6_row1column4 _v7_row1column5 _v8_row2column1 _v9_row2column2 _v10_row2column3
    _v11_row2column4 _v12_row2column5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v13_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v15_row3column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row3column4 _v17_row3column5)))))) (theSixChargeOutputsCollectTheirFiveExactFactorColumns _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5) _v13_row3column1 _v14_row3column2 _v15_row3column3 _v16_row3column4 _v17_row3column5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v28_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v29_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v30_row6column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v31_row6column4 _v32_row6column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v28_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v29_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v30_row6column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v31_row6column4 _v32_row6column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1) _v28_row6column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2) _v29_row6column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3) _v30_row6column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4) _v31_row6column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5) _v32_row6column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v28_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v29_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v30_row6column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v31_row6column4 _v32_row6column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v28_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v29_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v30_row6column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v31_row6column4 _v32_row6column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v19_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v20_row4column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v22_row4column5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row5column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v26_row5column4 _v27_row5column5)))))) (theSixChargeOutputsCollectTheirFiveExactFactorColumns _v1_K _v2_ring _v18_row4column1
    _v19_row4column2 _v20_row4column3 _v21_row4column4 _v22_row4column5 _v23_row5column1 _v24_row5column2 _v25_row5column3
    _v26_row5column4 _v27_row5column5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v28_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v29_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v30_row6column3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v31_row6column4 _v32_row6column5)))))) (theSixChargeOutputsCollectTheirFiveExactFactorColumns _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5) _v28_row6column1 _v29_row6column2 _v30_row6column3 _v31_row6column4 _v32_row6column5)))
    (theSixChargeOutputsCollectTheirFiveExactFactorColumns _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v8_row2column1) _v13_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v9_row2column2) _v14_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v10_row2column3) _v15_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v11_row2column4) _v16_row3column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row1column5 _v12_row2column5) _v17_row3column5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column1 _v23_row5column1) _v28_row6column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row4column2 _v24_row5column2) _v29_row6column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v20_row4column3 _v25_row5column3) _v30_row6column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v21_row4column4 _v26_row5column4) _v31_row6column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v22_row4column5 _v27_row5column5) _v32_row6column5)))

opaque theSixActualTriplingFactorsHaveTheirCombinedRestriction (_v1_K : Type) (_v2_ring :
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

opaque triplingCollectsTheThreeShortBlocksAndTheTwoReturnedFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_factor1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_factor2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_factor3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_factor4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_factor5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 _v4_factor2))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v7_factor5 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v3_factor1 _v4_factor2))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v4_factor2))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    _v4_factor2))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v4_factor2))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_factor1 _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v4_factor2 _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction
    _v1_K _v2_ring _v6_factor4 _v6_factor4 _v7_factor5 _v7_factor5
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_factor1 _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v4_factor2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v5_factor3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v4_factor2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v4_factor2 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v5_factor3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5) (packedProductSwap _v1_K _v2_ring _v4_factor2 _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    _v5_factor3 _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_factor4 _v7_factor5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v3_factor1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v5_factor3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v3_factor1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v3_factor1 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v5_factor3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)) (packedProductSwap _v1_K _v2_ring _v3_factor1 _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    _v5_factor3 _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_factor4 _v7_factor5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_factor1 _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v4_factor2) _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v6_factor4) _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v4_factor2) _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v4_factor2 _v6_factor4 _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v4_factor2) _v7_factor5 _v7_factor5 (packedProductSwap _v1_K _v2_ring _v4_factor2 _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    _v6_factor4 _v4_factor2 _v7_factor5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v3_factor1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v3_factor1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v3_factor1 _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v7_factor5) (packedProductSwap _v1_K _v2_ring _v3_factor1 _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v7_factor5))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    _v6_factor4 _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_factor2 _v7_factor5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v4_factor2)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v6_factor4 _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_factor1 _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_factor1) (packedProductSwap _v1_K _v2_ring _v4_factor2 _v7_factor5)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v4_factor2))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v6_factor4 _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v4_factor2)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v4_factor2)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v3_factor1) _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v4_factor2)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v7_factor5) _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v3_factor1) _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v3_factor1 _v7_factor5 _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v3_factor1) _v4_factor2 _v4_factor2 (packedProductSwap _v1_K _v2_ring _v3_factor1 _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v4_factor2)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    _v7_factor5 _v3_factor1 _v4_factor2)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 _v4_factor2)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    _v4_factor2))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 _v4_factor2)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v6_factor4 _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    _v4_factor2)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v6_factor4 _v7_factor5
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    _v4_factor2))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_factor4 _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    _v4_factor2)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4) _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    _v4_factor2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4) _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    _v7_factor5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v5_factor3 _v6_factor4 _v7_factor5))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v6_factor4) _v7_factor5 _v7_factor5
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
    _v2_ring _v6_factor4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v7_factor5)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_factor1 _v3_factor1 _v4_factor2 _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v4_factor2))))))

opaque unpackTriplingFactors1 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v9_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v10_second _v11_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v12_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v13_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v15_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v14_second _v15_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v17_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v19_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v18_second _v19_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v20_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v21_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v22_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v23_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v22_second _v23_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v24_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v25_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v26_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v27_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v26_second _v27_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v28_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v29_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v30_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v31_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v30_second _v31_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v32_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v32_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v33_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v34_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v35_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v34_second _v35_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v36_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v36_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v37_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v38_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v39_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v38_second _v39_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v41_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v42_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v43_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v42_second _v43_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v44_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v44_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v45_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v46_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v47_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v46_second _v47_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v48_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v48_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v49_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v50_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v51_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v50_second _v51_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v52_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v52_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v53_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v54_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v55_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v54_second _v55_third)))))))) ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v57_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v58_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v59_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v58_second _v59_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v60_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v60_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v61_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v62_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v63_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v62_second _v63_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v64_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v64_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v65_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v66_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v67_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v66_second _v67_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v68_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v68_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v69_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v70_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v71_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v70_second _v71_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v72_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v72_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v73_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v74_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v75_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v74_second _v75_third)))))))) ((fun (_v76_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v76_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v77_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v78_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v79_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v78_second _v79_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v80_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v80_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v81_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v82_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v83_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v82_second _v83_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))

opaque unpackTriplingFactors2 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v9_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v10_second _v11_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v13_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v15_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v14_second _v15_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v17_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v19_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v18_second _v19_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v21_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v22_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v23_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v22_second _v23_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v24_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v25_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v26_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v27_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v26_second _v27_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v28_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v29_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v30_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v31_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v30_second _v31_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v32_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v32_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v33_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v34_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v35_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v34_second _v35_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v36_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v36_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v37_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v38_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v39_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v38_second _v39_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v41_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v42_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v43_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v42_second _v43_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v44_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v44_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v45_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v46_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v47_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v46_second _v47_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v48_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v48_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v49_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v50_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v51_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v50_second _v51_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v52_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v52_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v53_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v54_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v55_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v54_second _v55_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v57_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v58_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v59_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v58_second _v59_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v60_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v60_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v61_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v62_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v63_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v62_second _v63_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (theActualTriplingRestrictionPermutesItsLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v64_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v64_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v65_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v66_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v67_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v66_second _v67_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v68_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v68_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v69_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v70_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v71_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v70_second _v71_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v72_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v72_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v73_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v74_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v75_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v74_second _v75_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v76_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v76_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v77_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v78_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v79_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v78_second _v79_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v80_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v80_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v81_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v82_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v83_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v82_second _v83_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v84_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v84_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v85_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v86_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v87_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v86_second _v87_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v88_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v88_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v89_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v90_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v91_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v90_second _v91_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v92_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v92_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v93_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v94_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v95_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v94_second _v95_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v96_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v96_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v97_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v98_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v99_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v98_second _v99_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v100_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v100_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v101_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v102_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v103_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v102_second _v103_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v104_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v105_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v106_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v107_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v106_second _v107_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v108_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v108_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v109_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v110_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v111_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v110_second _v111_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v112_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v113_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v114_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v115_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v114_second _v115_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v116_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v116_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v117_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v118_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v119_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v118_second _v119_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapForward _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_wordCountPredecessor)) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring ((fun
    (_v120_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v120_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v121_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v122_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v123_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v122_second _v123_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v124_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v124_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v125_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v126_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v127_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v126_second _v127_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v128_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v128_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v129_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v130_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v131_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v130_second _v131_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v132_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v132_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v133_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v134_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v135_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v134_second _v135_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (triplingDiagonalIsUnchangedByTheLastTwoAxesSwapForward _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_wordCountPredecessor)) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v136_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v136_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v137_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v138_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v139_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v138_second _v139_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v140_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v140_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v141_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v142_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v143_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v142_second _v143_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v144_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v144_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v145_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v146_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v147_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v146_second _v147_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v148_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v148_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v149_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v150_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v151_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v150_second _v151_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v152_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v152_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v153_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v154_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v155_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v154_second _v155_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v156_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v156_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v157_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v158_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v159_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v158_second _v159_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (theActualTriplingRestrictionPermutesItsLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K
    _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v160_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v160_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v161_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v162_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v163_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v162_second _v163_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v164_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v164_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v165_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v166_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v167_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v166_second _v167_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v168_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v168_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v169_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v170_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v171_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v170_second _v171_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v172_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v172_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v173_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v174_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v175_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v174_second _v175_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v176_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v176_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v177_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v178_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v179_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v178_second _v179_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))

opaque unpackTriplingFactors3 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v9_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v10_second _v11_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v13_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v15_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v14_second _v15_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v17_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v19_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v18_second _v19_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v21_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v22_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v23_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v22_second _v23_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v24_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v25_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v26_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v27_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v26_second _v27_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v28_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v29_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v30_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v31_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v30_second _v31_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v32_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v32_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v33_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v34_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v35_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v34_second _v35_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v36_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v36_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v37_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v38_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v39_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v38_second _v39_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v41_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v42_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v43_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v42_second _v43_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v44_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v44_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v45_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v46_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v47_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v46_second _v47_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v48_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v48_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v49_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v50_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v51_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v50_second _v51_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v52_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v52_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v53_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v54_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v55_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v54_second _v55_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v57_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v58_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v59_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v58_second _v59_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v60_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v60_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v61_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v62_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v63_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v62_second _v63_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v64_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v64_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v65_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v66_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v67_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v66_second _v67_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v68_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v68_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v69_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v70_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v71_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v70_second _v71_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v72_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v72_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v73_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v74_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v75_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v74_second _v75_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v76_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v76_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v77_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v78_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v79_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v78_second _v79_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v80_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v80_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v81_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v82_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v83_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v82_second _v83_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v84_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v84_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v85_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v86_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v87_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v86_second _v87_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v88_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v88_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v89_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v90_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v91_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v90_second _v91_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v92_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v92_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v93_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v94_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v95_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v94_second _v95_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (theActualTriplingRestrictionPermutesItsLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v96_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v96_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v97_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v98_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v99_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v98_second _v99_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v100_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v100_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v101_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v102_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v103_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v102_second _v103_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v104_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v105_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v106_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v107_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v106_second _v107_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v108_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v108_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v109_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v110_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v111_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v110_second _v111_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v112_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v113_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v114_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v115_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v114_second _v115_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v116_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v116_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v117_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v118_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v119_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v118_second _v119_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (triplingDiagonalIsUnchangedByTheLastTwoAxesSwapForward _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_wordCountPredecessor)) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring ((fun
    (_v120_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v120_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v121_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v122_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v123_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v122_second _v123_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v124_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v124_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v125_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v126_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v127_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v126_second _v127_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v128_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v128_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v129_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v130_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v131_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v130_second _v131_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v132_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v132_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v133_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v134_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v135_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v134_second _v135_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapForward _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_wordCountPredecessor)) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v136_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v136_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v137_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v138_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v139_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v138_second _v139_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v140_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v140_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v141_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v142_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v143_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v142_second _v143_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v144_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v144_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v145_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v146_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v147_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v146_second _v147_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v148_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v148_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v149_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v150_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v151_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v150_second _v151_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v152_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v152_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v153_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v154_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v155_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v154_second _v155_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v156_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v156_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v157_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v158_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v159_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v158_second _v159_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (theActualTriplingRestrictionPermutesItsLastTwoAxes _v1_K
    _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v160_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v160_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v161_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v162_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v163_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v162_second _v163_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v164_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v164_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v165_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v166_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v167_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v166_second _v167_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v168_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v168_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v169_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v170_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v171_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v170_second _v171_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v172_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v172_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v173_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v174_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v175_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v174_second _v175_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v176_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v176_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v177_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v178_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v179_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v178_second _v179_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))

opaque unpackTriplingFactors4 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v9_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v10_second _v11_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v13_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v15_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v14_second _v15_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v17_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v19_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v18_second _v19_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v21_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v22_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v23_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v22_second _v23_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v24_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v25_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v26_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v27_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v26_second _v27_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v28_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v29_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v30_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v31_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v30_second _v31_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v32_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v32_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v33_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v34_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v35_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v34_second _v35_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v36_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v36_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v37_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v38_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v39_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v38_second _v39_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v41_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v42_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v43_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v42_second _v43_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v44_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v44_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v45_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v46_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v47_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v46_second _v47_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v48_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v48_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v49_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v50_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v51_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v50_second _v51_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v52_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v52_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v53_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v54_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v55_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v54_second _v55_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v56_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v57_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v58_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v59_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v58_second _v59_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v60_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v60_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v61_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v62_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v63_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v62_second _v63_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v64_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v64_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v65_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v66_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v67_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v66_second _v67_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v68_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v68_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v69_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v70_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v71_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v70_second _v71_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v72_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v72_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v73_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v74_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v75_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v74_second _v75_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v76_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v76_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v77_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v78_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v79_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v78_second _v79_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v80_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v80_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v81_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v82_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v83_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v82_second _v83_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v84_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v84_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v85_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v86_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v87_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v86_second _v87_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapForward _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_wordCountPredecessor)) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring ((fun
    (_v88_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v88_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v89_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v90_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v91_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v90_second _v91_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v92_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v92_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v93_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v94_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v95_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v94_second _v95_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v96_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v96_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v97_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v98_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v99_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v98_second _v99_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v100_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v100_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v101_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v102_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v103_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v102_second _v103_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v104_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v105_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v106_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v107_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v106_second _v107_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v108_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v108_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v109_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v110_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v111_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v110_second _v111_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K
    _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_sectorCounts)))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v112_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v113_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v114_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v115_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v114_second _v115_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v116_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v116_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v117_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v118_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v119_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v118_second _v119_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v120_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v120_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v121_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v122_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v123_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v122_second _v123_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v124_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v124_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v125_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v126_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v127_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v126_second _v127_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v128_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v128_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v129_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v130_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v131_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v130_second _v131_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor
    _v1_K _v2_ring _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (_v7_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v4_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v7_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
