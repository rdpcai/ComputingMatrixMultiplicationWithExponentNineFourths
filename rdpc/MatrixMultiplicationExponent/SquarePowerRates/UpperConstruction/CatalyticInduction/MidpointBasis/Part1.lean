import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.FiniteData.Division
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointBasis

theorem midpointOrdinalAtMostItsSuccessor (_v1_ordinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_ordinal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_ordinal)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v3_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v4_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v3_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previousTrialBound) _v4_previousTrial))) _v1_ordinal)

def midpointSectorLabelOfPackedCoordinate (_v1_longerSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_shorterSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_longerSize _v2_shorterSize))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  (xmlSumElim% ((fun (_v4_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v5_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_longerSize _v2_shorterSize _v3_coordinate)))

def midpointTwoSectorConstantTensor (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_F) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))) (fun (_v6_firstLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor))) => (fun (_v7_secondLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun (_v8_thirdLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (xmlSumElim% ((fun
    (_v9_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v10_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstLeg)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v10_ordinalEqual)))) ((fun (_v11_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v8_thirdLeg))))) ((fun (_v12_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v13_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v14_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstLeg)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v12_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v14_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v8_thirdLeg)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    _v7_secondLeg)))))))))

theorem midpointDifferentSectorsKillTheActualConvolutionCoefficient (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor))) (_v7_secondCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) (_v8_thirdCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) (_v9_differentSectors :
    ((((midpointSectorLabelOfPackedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    _v7_secondCoordinate) = (midpointSectorLabelOfPackedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v8_thirdCoordinate)) → False) : Prop)) :
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius) _v6_firstCoordinate _v7_secondCoordinate _v8_thirdCoordinate) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) :=
  ((xmlSumRec% ((fun (_v72_branchEvidence : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))))) => (∀ (_v77_argument : ((((xmlSumElim% ((fun (_v73_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v74_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v72_branchEvidence)) = (xmlSumElim% ((fun (_v75_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v76_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v8_thirdCoordinate)))) →
    False) : Prop)), ((xmlSumElim% ((fun (_v78_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun
    (_v79_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v78_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v79_ordinalEqual)))) ((fun (_v80_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v8_thirdCoordinate))))) ((fun (_v81_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v82_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v83_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v81_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v83_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v8_thirdCoordinate)))))
    (_v72_branchEvidence)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    _v7_secondCoordinate)) ((fun (_v10_leftEvidence : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) => (xmlSumRec% ((fun
    (_v29_branchEvidence : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))))) => (∀ (_v34_argument : ((((xmlSumElim% ((fun (_v30_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v31_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v10_leftEvidence)))) = (xmlSumElim% ((fun (_v32_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v33_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v29_branchEvidence))) → False) : Prop)), ((xmlSumElim% ((fun
    (_v35_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v36_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v35_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v36_ordinalEqual)))) ((fun (_v37_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v29_branchEvidence)))) ((fun (_v38_ordinalDifferent
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v39_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v40_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v38_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v40_ordinalDifferent)))) (_v29_branchEvidence)))) ((xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v10_leftEvidence)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v8_thirdCoordinate)) ((fun (_v11_leftEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) => (fun
    (_v16_distinct : ((((xmlSumElim% ((fun (_v12_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v13_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v10_leftEvidence)))) = (xmlSumElim%
    ((fun (_v14_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v15_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v11_leftEvidence)))))
    → False) : Prop)) => (@False.elim ((xmlSumElim% ((fun (_v17_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun
    (_v18_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v17_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v18_ordinalEqual)))) ((fun (_v19_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v11_leftEvidence))))))
    ((fun (_v20_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v21_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v22_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v20_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v22_ordinalDifferent)))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v11_leftEvidence)))))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v10_leftEvidence)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (_v16_distinct rfl))))) ((fun (_v23_rightEvidence : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (fun (_v28_distinct : ((((xmlSumElim% ((fun (_v24_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v25_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v10_leftEvidence)))) = (xmlSumElim% ((fun (_v26_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v27_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v23_rightEvidence))))) → False) : Prop)) => rfl)))))) ((fun (_v41_rightEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumRec% ((fun (_v60_branchEvidence : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))))) => (∀ (_v65_argument :
    ((((xmlSumElim% ((fun (_v61_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v62_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v41_rightEvidence)))) = (xmlSumElim%
    ((fun (_v63_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v64_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v60_branchEvidence))) → False) : Prop)), ((xmlSumElim% ((fun (_v66_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v67_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v66_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v67_ordinalEqual)))) ((fun (_v68_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v60_branchEvidence)))) ((fun (_v69_ordinalDifferent
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v70_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v71_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v69_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v71_ordinalDifferent)))) (_v60_branchEvidence)))) ((xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v41_rightEvidence)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v8_thirdCoordinate)) ((fun (_v42_leftEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) => (fun
    (_v47_distinct : ((((xmlSumElim% ((fun (_v43_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v44_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v41_rightEvidence)))) = (xmlSumElim%
    ((fun (_v45_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v46_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v42_leftEvidence)))))
    → False) : Prop)) => rfl))) ((fun (_v48_rightEvidence : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (fun (_v53_distinct : ((((xmlSumElim% ((fun (_v49_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v50_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v41_rightEvidence)))) = (xmlSumElim% ((fun (_v51_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v52_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v48_rightEvidence))))) → False) : Prop)) => (@False.elim ((xmlSumElim% ((fun
    (_v54_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v55_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v54_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v55_ordinalEqual)))) ((fun (_v56_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))
    (_v48_rightEvidence)))))) ((fun (_v57_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v58_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v59_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v57_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v59_ordinalDifferent)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v48_rightEvidence)))))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v41_rightEvidence)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (_v53_distinct rfl))))))))) _v9_differentSectors)

theorem midpointMatchedLongSectorIsTheActualConvolutionCoefficient (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor))) (_v7_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) (_v8_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) :
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius) _v6_first (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))) = (xmlSumElim% ((fun (_v9_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v10_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v10_ordinalEqual)))) ((fun (_v11_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))) ((fun
    (_v12_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v13_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v14_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v12_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v14_ordinalDifferent)))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v7_second))))) :=
  (@Eq.ndrec _v1_F (xmlSumElim% ((fun (_v15_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun
    (_v16_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v15_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v16_ordinalEqual)))) ((fun (_v17_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((fun
    (_v18_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v19_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v20_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v18_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v20_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v7_second)))) (fun (_v21_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius) _v6_first (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))) _v21_changedOrdinal)) (@Eq.ndrec (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))) (fun (_v22_changedOrdinal
    : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))))) => (@Eq _v1_F (xmlSumElim% ((fun
    (_v23_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v24_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v23_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v24_ordinalEqual)))) ((fun (_v25_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((fun
    (_v26_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v27_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v28_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v26_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v28_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))))) (xmlSumElim% ((fun
    (_v29_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v30_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v29_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v30_ordinalEqual)))) ((fun (_v31_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((fun
    (_v32_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v33_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v34_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v32_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v34_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))))) (_v22_changedOrdinal)))) rfl (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))) (xmlSumElim% ((fun
    (_v35_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v36_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v35_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v36_ordinalEqual)))) ((fun (_v37_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))) ((fun
    (_v38_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v39_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v40_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v38_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v40_ordinalDifferent)))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v7_second)))) (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))) (fun (_v41_changedOrdinal : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))))) => (@Eq _v1_F
    (xmlSumElim% ((fun (_v42_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun
    (_v43_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v42_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v43_ordinalEqual)))) ((fun (_v44_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((fun
    (_v45_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v46_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v47_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v45_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v47_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v7_second)))) (xmlSumElim% ((fun (_v48_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v49_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v48_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v49_ordinalEqual)))) ((fun (_v50_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v41_changedOrdinal)))) ((fun (_v51_ordinalDifferent
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v52_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v53_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v51_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v53_ordinalDifferent)))) (_v41_changedOrdinal)))) ((xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))))) rfl (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))

theorem midpointMatchedShortSectorIsTheActualConvolutionCoefficient (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor))) (_v7_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v8_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) :
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius) _v6_first (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))) = (xmlSumElim% ((fun (_v9_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v10_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v10_ordinalEqual)))) ((fun (_v11_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))) ((fun
    (_v12_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v13_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v14_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v12_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v14_ordinalDifferent)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v7_second))))) :=
  (@Eq.ndrec _v1_F (xmlSumElim% ((fun (_v15_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun
    (_v16_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v15_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v16_ordinalEqual)))) ((fun (_v17_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((fun
    (_v18_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v19_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v20_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v18_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v20_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v7_second)))) (fun (_v21_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius) _v6_first (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))) _v21_changedOrdinal)) (@Eq.ndrec (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))) (fun (_v22_changedOrdinal
    : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))))) => (@Eq _v1_F (xmlSumElim% ((fun
    (_v23_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v24_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v23_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v24_ordinalEqual)))) ((fun (_v25_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((fun
    (_v26_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v27_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v28_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v26_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v28_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))))) (xmlSumElim% ((fun
    (_v29_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v30_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v29_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v30_ordinalEqual)))) ((fun (_v31_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((fun
    (_v32_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v33_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v34_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v32_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v34_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))))) (_v22_changedOrdinal)))) rfl (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))) (xmlSumElim% ((fun
    (_v35_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v36_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v35_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v36_ordinalEqual)))) ((fun (_v37_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))) ((fun
    (_v38_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v39_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v40_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v38_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v40_ordinalDifferent)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v7_second)))) (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))) (fun (_v41_changedOrdinal : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))))) => (@Eq _v1_F
    (xmlSumElim% ((fun (_v42_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun
    (_v43_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v42_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v43_ordinalEqual)))) ((fun (_v44_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((fun
    (_v45_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v46_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v47_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v45_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v47_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v7_second)))) (xmlSumElim% ((fun (_v48_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v49_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v48_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v49_ordinalEqual)))) ((fun (_v50_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v41_changedOrdinal)))) ((fun (_v51_ordinalDifferent
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v52_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v53_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v51_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v53_ordinalDifferent)))) (_v41_changedOrdinal)))) ((xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) (_v7_second)))))) rfl (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) (_v8_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v8_third)))))

theorem midpointLongSectorJoinRecoversItsSymbol (_v1_longerSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_shorterSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) : ((midpointSectorLabelOfPackedCoordinate _v1_longerSize
    _v2_shorterSize (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v1_longerSize _v2_shorterSize (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_shorterSize)) (_v3_coordinate)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_longerSize _v2_shorterSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v1_longerSize _v2_shorterSize (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_shorterSize)) (_v3_coordinate)))) (fun (_v4_changedOrdinal : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_shorterSize)))) => ((xmlSumElim% ((fun (_v5_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_longerSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v6_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    _v1_longerSize _v2_shorterSize (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v1_longerSize _v2_shorterSize
    (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) (_v3_coordinate)))))) = (xmlSumElim% ((fun
    (_v7_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v8_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v4_changedOrdinal)))) rfl (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) (_v3_coordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin _v1_longerSize _v2_shorterSize (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_shorterSize)) (_v3_coordinate))))

theorem midpointShortSectorJoinRecoversItsSymbol (_v1_longerSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_shorterSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) : ((midpointSectorLabelOfPackedCoordinate _v1_longerSize
    _v2_shorterSize (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v1_longerSize _v2_shorterSize (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_shorterSize)) (_v3_coordinate)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_longerSize _v2_shorterSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v1_longerSize _v2_shorterSize (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_shorterSize)) (_v3_coordinate)))) (fun (_v4_changedOrdinal : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_shorterSize)))) => ((xmlSumElim% ((fun (_v5_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_longerSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v6_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    _v1_longerSize _v2_shorterSize (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v1_longerSize _v2_shorterSize
    (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) (_v3_coordinate)))))) = (xmlSumElim% ((fun
    (_v7_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v8_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v4_changedOrdinal)))) rfl (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_shorterSize)) (_v3_coordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin _v1_longerSize _v2_shorterSize (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_longerSize)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_shorterSize)) (_v3_coordinate))))

def midpointOrdinalDelta (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_leftOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rightOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_F :=
  (xmlSumElim% ((fun (_v5_ordinalEqual : (_v3_leftOrdinal = _v4_rightOrdinal)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v6_ordinalDifferent : (((_v3_leftOrdinal =
    _v4_rightOrdinal) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_leftOrdinal _v4_rightOrdinal)))

theorem midpointDeltaOnDifferentOrdinals (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_leftOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rightOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_different : (((_v3_leftOrdinal = _v4_rightOrdinal) → False) : Prop)) :
    ((midpointOrdinalDelta _v1_F _v2_ring _v3_leftOrdinal _v4_rightOrdinal) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) :=
  (xmlSumRec% ((fun (_v8_branchEvidence : (xmlCoproduct% ((_v3_leftOrdinal = _v4_rightOrdinal)) ((((_v3_leftOrdinal =
    _v4_rightOrdinal) → False) : Prop)))) => ((xmlSumElim% ((fun (_v9_ordinalEqual : (_v3_leftOrdinal = _v4_rightOrdinal)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v10_ordinalDifferent : (((_v3_leftOrdinal =
    _v4_rightOrdinal) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (_v8_branchEvidence)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_leftOrdinal _v4_rightOrdinal)) ((fun (_v6_leftEvidence
    : (_v3_leftOrdinal = _v4_rightOrdinal)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v5_different _v6_leftEvidence)))) ((fun
    (_v7_rightEvidence : (((_v3_leftOrdinal = _v4_rightOrdinal) → False) : Prop)) => rfl)))

theorem midpointDeltaOnEqualOrdinals (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_leftOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rightOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_equal : (_v3_leftOrdinal = _v4_rightOrdinal)) : ((midpointOrdinalDelta
    _v1_F _v2_ring _v3_leftOrdinal _v4_rightOrdinal) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) :=
  (xmlSumRec% ((fun (_v8_branchEvidence : (xmlCoproduct% ((_v3_leftOrdinal = _v4_rightOrdinal)) ((((_v3_leftOrdinal =
    _v4_rightOrdinal) → False) : Prop)))) => ((xmlSumElim% ((fun (_v9_ordinalEqual : (_v3_leftOrdinal = _v4_rightOrdinal)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v10_ordinalDifferent : (((_v3_leftOrdinal =
    _v4_rightOrdinal) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (_v8_branchEvidence)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_leftOrdinal _v4_rightOrdinal)) ((fun (_v6_leftEvidence
    : (_v3_leftOrdinal = _v4_rightOrdinal)) => rfl)) ((fun (_v7_rightEvidence : (((_v3_leftOrdinal = _v4_rightOrdinal) → False) :
    Prop)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (_v7_rightEvidence _v5_equal)))))

def midpointTwoLaneConvolutionSource (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_F) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_F _v2_ring (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_middleSecondPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) (fun (_v5_firstLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor))) => (fun (_v6_secondLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor))) => (fun (_v7_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v5_firstLeg)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor) _v6_secondLeg)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) _v7_thirdLeg)))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v8_firstLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v9_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v10_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_secondLeg) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_thirdLeg)))))))))

def midpointBelowCut (_v1_ordinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_cut : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Bool :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v4_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    Bool)) (fun (_v5_rightOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool) false (fun (_v7_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previousTrial : Bool) => true)) _v5_rightOrdinal)) (fun
    (_v9_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previousTrial : (∀ (_v10_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), Bool)) => (fun (_v12_rightOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v13_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool) false (fun (_v14_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial : Bool) => (_v11_previousTrial
    _v14_previousTrialBound))) _v12_rightOrdinal)))) _v1_ordinal) _v2_cut)

theorem midpointLinearPolynomialReadsItsTwoCoefficients (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v4_stageValue : _v1_F) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v5_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v3_coefficients _v5_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_degree)))))
    = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v4_stageValue))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v6_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v7_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v3_coefficients _v7_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_degree)))))
    _v6_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v8_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v9_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v3_coefficients _v9_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_degree)))))
    _v8_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (fun (_v10_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun (_v11_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v11_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v10_degree))))) (fun (_v12_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v13_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v13_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_degree))))) _v12_changedOrdinal)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v14_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v14_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v15_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun (_v16_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v16_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_degree)))) (fun (_v17_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v18_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun (_v19_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v19_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v19_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v18_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v20_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v21_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun
    (_v22_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v21_degree)))) _v20_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v23_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((fun (_v24_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun (_v25_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v25_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v24_degree))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v23_degree))))) (fun (_v26_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v27_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun
    (_v28_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v28_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v28_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v27_degree)))) _v26_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (fun (_v29_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun (_v30_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v30_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v30_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v29_degree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v31_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((fun (_v32_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun (_v33_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v33_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v33_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v32_degree))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v31_degree)))) (fun (_v34_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v35_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((fun (_v36_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun (_v37_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v37_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v37_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v36_degree))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v35_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v34_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_zero _v1_F _v2_ring (fun (_v38_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((fun
    (_v39_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun (_v40_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients _v40_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_degree))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v39_degree))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v38_degree)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v41_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v41_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v42_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v42_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v43_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v43_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero _v1_F _v2_ring _v4_stageValue)) (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F
    _v2_ring (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v4_stageValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (fun (_v44_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v4_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v44_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_stageValue) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v45_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (_v3_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v3_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v45_changedOrdinal))) rfl _v4_stageValue (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v4_stageValue) (fun (_v46_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v46_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_stageValue) (fun (_v47_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v47_changedOrdinal)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_succ _v1_F _v2_ring _v4_stageValue
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v4_stageValue) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_stageValue
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v48_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v4_stageValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_stageValue)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v48_changedOrdinal _v4_stageValue))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero
    _v1_F _v2_ring _v4_stageValue))) _v4_stageValue (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring
    _v4_stageValue)))))

def midpointDecideNaturalCut (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left) _v2_right))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_right _v1_left))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v4_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_trialBound) _v4_argument)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_argument _v3_trialBound))))) (fun
    (_v5_rightOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_trialBound))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_trialBound rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v7_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previousTrial : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_previousTrialBound))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v7_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v7_previousTrialBound))))))
    _v5_rightOrdinal)) (fun (_v9_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v11_previousTrial : (∀ (_v10_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v10_argument)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_argument
    _v9_previousTrialBound))))) => (fun (_v12_rightOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v13_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound)) _v13_trialBound)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v13_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))) (fun (_v14_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)) _v14_previousTrialBound))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v14_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))) => (xmlSumElim% ((fun (_v16_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)) => (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound _v16_ordinalEqual))))) ((fun (_v17_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v14_previousTrialBound _v9_previousTrialBound)) => (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v14_previousTrialBound _v9_previousTrialBound
    _v17_ordinalDifferent))))) ((_v11_previousTrial _v14_previousTrialBound))))) _v12_rightOrdinal)))) _v1_left) _v2_right)

def midpointRemoveOrdinalPrefix (_v1_prefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_ordinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v4_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (fun (_v5_larger : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    _v5_larger) (fun (_v6_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previousTrial : (∀
    (_v7_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun
    (_v9_larger : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (_v8_previousTrial
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v9_larger))))) _v1_prefix) _v2_ordinal)

def midpointInputBasisProfile (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) (_v8_targetIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) : (PSigma (fun
    (_v10_firstValue : (PSigma (fun (_v9_firstValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun
    (_v12_firstValue : (PSigma (fun (_v11_firstValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma
    (fun (_v13_firstValue : _v1_F) => _v1_F)))))) :=
  (xmlSumElim% ((fun (_v14_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun
    (_v15_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v14_ordinalEqual))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) => (PSigma.mk (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v14_ordinalEqual)
    false) (PSigma.mk (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))))) ((fun (_v16_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v14_ordinalEqual))) =>
    (PSigma.mk (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v14_ordinalEqual))
    true) (PSigma.mk (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))))) ((midpointDecideNaturalCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v14_ordinalEqual)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))))) ((fun (_v17_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (PSigma.mk (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v17_ordinalDifferent) true) (PSigma.mk (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v17_ordinalDifferent) _v5_radius) false)
    (PSigma.mk (PSigma.fst _v7_stageUnit) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst
    _v7_stageUnit))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v8_targetIndex)))

def midpointPhysicalOrdinalOrInactiveSlot (_v1_lastOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_ordinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal)) :=
  (xmlSumElim% ((fun (_v3_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_ordinal) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastOrdinal))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal) _v2_ordinal _v3_ordinalEqual))) ((fun
    (_v4_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal) _v2_ordinal)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_lastOrdinal))) ((midpointDecideNaturalCut _v2_ordinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal))))

def midpointPhysicalInputRows (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) (_v8_targetIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) : (PSigma (fun
    (_v9_firstValue : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (PSigma
    (fun (_v10_firstValue : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (PSigma
    (fun (_v11_firstValue : _v1_F) => _v1_F)))))) :=
  (PSigma.mk ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_stageUnit _v8_targetIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v8_targetIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v8_targetIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v8_targetIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_stageUnit _v8_targetIndex)))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v8_targetIndex)))))))

def midpointOutputBasisProfile (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_targetIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))))) : (PSigma (fun (_v9_firstValue : (PSigma (fun (_v8_firstValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v11_firstValue : (PSigma (fun (_v10_firstValue
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v12_firstValue : _v1_F) => _v1_F)))))) :=
  (xmlSumElim% ((fun (_v13_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (PSigma.mk (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v13_ordinalEqual) false) (PSigma.mk (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v13_ordinalEqual))
    true) (PSigma.mk (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v13_ordinalEqual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v13_ordinalEqual)
    _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))))) ((fun (_v14_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) => (PSigma.mk (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v14_ordinalDifferent)
    true) (PSigma.mk (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.mk _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v7_targetIndex)))

def midpointPhysicalOutputRows (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_targetIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))))) : (PSigma (fun (_v8_firstValue : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (PSigma
    (fun (_v9_firstValue : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (PSigma (fun (_v10_firstValue : _v1_F) => _v1_F)))))) :=
  (PSigma.mk ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_targetIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_targetIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_targetIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_targetIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (PSigma.fst (PSigma.snd (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_targetIndex)))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_targetIndex)))))))

def midpointPhysicalStageEvaluation (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_F) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v8_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v9_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v10_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v11_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v11_targetAddress))))) _v9_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstLeg ((fun (_v12_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v12_targetAddress))) _v9_secondLeg) _v10_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v13_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v13_targetAddress))))) _v9_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstLeg ((fun (_v14_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v14_targetAddress)))) _v9_secondLeg) _v10_thirdLeg)))))))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v15_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v16_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v17_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v18_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v18_targetAddress))))) _v16_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v15_firstLeg ((fun (_v19_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v19_targetAddress))) _v16_secondLeg) _v17_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v20_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v20_targetAddress))))) _v16_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v15_firstLeg ((fun (_v21_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v21_targetAddress)))) _v16_secondLeg) _v17_thirdLeg)))))))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))) (fun (_v29_firstLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v22_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v23_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v24_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v25_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v25_targetAddress))))) _v23_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v22_firstLeg ((fun (_v26_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v26_targetAddress))) _v23_secondLeg) _v24_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v27_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v27_targetAddress))))) _v23_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v22_firstLeg ((fun (_v28_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v28_targetAddress)))) _v23_secondLeg) _v24_thirdLeg)))))))))))) => (fun (_v37_secondLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v30_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v31_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v32_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v33_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v33_targetAddress))))) _v31_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v30_firstLeg ((fun (_v34_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v34_targetAddress))) _v31_secondLeg) _v32_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v35_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v35_targetAddress))))) _v31_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v30_firstLeg ((fun (_v36_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v36_targetAddress)))) _v31_secondLeg) _v32_thirdLeg)))))))))))) => (fun (_v38_thirdLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v39_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))))) => (PSigma.fst (PSigma.snd (PSigma.snd (midpointPhysicalOutputRows _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v39_targetAddress))))) _v38_thirdLeg)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v40_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v41_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v42_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v43_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v43_targetAddress))))) _v41_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v40_firstLeg ((fun (_v44_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v44_targetAddress))) _v41_secondLeg) _v42_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v45_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v45_targetAddress))))) _v41_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v40_firstLeg ((fun (_v46_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v46_targetAddress)))) _v41_secondLeg) _v42_thirdLeg))))))))) _v29_firstLeg _v37_secondLeg ((fun
    (_v47_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (PSigma.fst
    (midpointPhysicalOutputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v47_targetAddress))) _v38_thirdLeg))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun
    (_v48_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalOutputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v48_targetAddress))))) _v38_thirdLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v49_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v50_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v51_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v52_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v52_targetAddress))))) _v50_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v49_firstLeg ((fun (_v53_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v53_targetAddress))) _v50_secondLeg) _v51_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v54_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v54_targetAddress))))) _v50_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v49_firstLeg ((fun (_v55_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v55_targetAddress)))) _v50_secondLeg) _v51_thirdLeg))))))))) _v29_firstLeg _v37_secondLeg ((fun
    (_v56_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (PSigma.fst
    (PSigma.snd (midpointPhysicalOutputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v56_targetAddress)))) _v38_thirdLeg))))))))))

def midpointSparseCoordinateRow (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) (_v5_secondAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) (_v6_firstWeight : _v1_F) (_v7_secondWeight : _v1_F)
    (_v8_sourceAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_firstWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v4_firstAddress _v8_sourceAddress)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress _v8_sourceAddress)))

theorem midpointSparseRowContractsTwoActualCoordinates (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_sourceSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) (_v5_secondAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) (_v6_firstWeight :
    _v1_F) (_v7_secondWeight : _v1_F) (_v8_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_sourceSize)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v9_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v5_secondAddress _v6_firstWeight
    _v7_secondWeight _v9_sourceCoordinate) (_v8_values _v9_sourceCoordinate)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_firstWeight (_v8_values _v4_firstAddress)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v7_secondWeight (_v8_values _v5_secondAddress)))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight (_v8_values _v4_firstAddress))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v10_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v10_sourceCoordinate)) (_v8_values _v10_sourceCoordinate))))) (fun (_v11_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v12_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v5_secondAddress _v6_firstWeight
    _v7_secondWeight _v12_sourceCoordinate) (_v8_values _v12_sourceCoordinate)))) _v11_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_sourceSize (fun (_v13_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_firstWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v4_firstAddress _v13_sourceCoordinate)) (_v8_values _v13_sourceCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v14_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v14_sourceCoordinate)) (_v8_values _v14_sourceCoordinate))))) (fun (_v15_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v16_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v5_secondAddress _v6_firstWeight
    _v7_secondWeight _v16_sourceCoordinate) (_v8_values _v16_sourceCoordinate)))) _v15_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v17_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring ((fun (_v18_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_firstWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v4_firstAddress _v18_sourceCoordinate)) (_v8_values _v18_sourceCoordinate))) _v17_sourceCoordinate) ((fun
    (_v19_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v7_secondWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v5_secondAddress _v19_sourceCoordinate)) (_v8_values _v19_sourceCoordinate))) _v17_sourceCoordinate)))) (fun
    (_v20_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize
    (fun (_v21_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring _v3_sourceSize
    _v4_firstAddress _v5_secondAddress _v6_firstWeight _v7_secondWeight _v21_sourceCoordinate) (_v8_values
    _v21_sourceCoordinate)))) _v20_changedOrdinal)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    _v3_sourceSize (fun (_v22_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring _v3_sourceSize
    _v4_firstAddress _v5_secondAddress _v6_firstWeight _v7_secondWeight _v22_sourceCoordinate) (_v8_values
    _v22_sourceCoordinate))) (fun (_v23_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring ((fun (_v24_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v24_sourceCoordinate))
    (_v8_values _v24_sourceCoordinate))) _v23_sourceCoordinate) ((fun (_v25_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v25_sourceCoordinate)) (_v8_values _v25_sourceCoordinate))) _v23_sourceCoordinate))) (fun (_v26_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.right_distrib _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v26_sourceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v26_sourceCoordinate)) (_v8_values _v26_sourceCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v27_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v27_sourceCoordinate))
    (_v8_values _v27_sourceCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun
    (_v28_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v7_secondWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v5_secondAddress _v28_sourceCoordinate)) (_v8_values _v28_sourceCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_add _v1_F _v2_ring _v3_sourceSize (fun (_v29_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v29_sourceCoordinate))
    (_v8_values _v29_sourceCoordinate))) (fun (_v30_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v30_sourceCoordinate)) (_v8_values _v30_sourceCoordinate))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight (_v8_values _v4_firstAddress))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v31_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v31_sourceCoordinate)) (_v8_values _v31_sourceCoordinate))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v32_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v32_sourceCoordinate))
    (_v8_values _v32_sourceCoordinate)))) (fun (_v33_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_sourceSize (fun (_v34_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_firstWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v4_firstAddress _v34_sourceCoordinate)) (_v8_values _v34_sourceCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v35_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v35_sourceCoordinate)) (_v8_values _v35_sourceCoordinate))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v33_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun
    (_v36_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v7_secondWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v5_secondAddress _v36_sourceCoordinate)) (_v8_values _v36_sourceCoordinate))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight (_v8_values _v4_firstAddress)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v37_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v37_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v4_firstAddress _v37_sourceCoordinate))))) (fun (_v38_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v39_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v39_sourceCoordinate))
    (_v8_values _v39_sourceCoordinate)))) _v38_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v40_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_firstWeight ((fun (_v41_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v41_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress
    _v41_sourceCoordinate))) _v40_sourceCoordinate)))) (fun (_v42_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v43_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v43_sourceCoordinate))
    (_v8_values _v43_sourceCoordinate)))) _v42_changedOrdinal)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v3_sourceSize (fun (_v44_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_firstWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v4_firstAddress _v44_sourceCoordinate)) (_v8_values _v44_sourceCoordinate))) (fun (_v45_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_firstWeight ((fun (_v46_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v46_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress
    _v46_sourceCoordinate))) _v45_sourceCoordinate))) (fun (_v47_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v47_sourceCoordinate) (_v8_values _v47_sourceCoordinate))) (fun
    (_v48_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v49_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v49_sourceCoordinate))
    (_v8_values _v49_sourceCoordinate))) _v47_sourceCoordinate) _v48_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v47_sourceCoordinate)
    (_v8_values _v47_sourceCoordinate)) ((fun (_v50_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight ((fun
    (_v51_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v51_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress
    _v51_sourceCoordinate))) _v50_sourceCoordinate))) _v47_sourceCoordinate) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v47_sourceCoordinate) (_v8_values _v47_sourceCoordinate)) (fun
    (_v52_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_firstWeight (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v47_sourceCoordinate)
    (_v8_values _v47_sourceCoordinate))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    _v52_changedOrdinal))) rfl ((fun (_v53_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v53_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress
    _v53_sourceCoordinate))) _v47_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress _v47_sourceCoordinate)
    (_v8_values _v47_sourceCoordinate)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v54_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v54_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v4_firstAddress _v54_sourceCoordinate))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v55_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v55_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v4_firstAddress _v55_sourceCoordinate))))) (fun (_v56_changedOrdinal : _v1_F) => (@Eq _v1_F
    _v56_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v57_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v57_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v4_firstAddress _v57_sourceCoordinate))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_sourceSize (fun (_v58_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight ((fun (_v59_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v59_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v4_firstAddress _v59_sourceCoordinate))) _v58_sourceCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring _v3_sourceSize _v6_firstWeight (fun
    (_v60_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v60_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress
    _v60_sourceCoordinate)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight (_v8_values
    _v4_firstAddress)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun
    (_v61_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v61_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v4_firstAddress
    _v61_sourceCoordinate)))) (fun (_v62_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v63_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v63_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v4_firstAddress _v63_sourceCoordinate))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_firstWeight _v62_changedOrdinal))) rfl (_v8_values _v4_firstAddress)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_weightedDelta _v1_F _v2_ring _v3_sourceSize _v8_values
    _v4_firstAddress))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_firstWeight (_v8_values _v4_firstAddress))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight (_v8_values _v5_secondAddress)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun
    (_v64_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v7_secondWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v5_secondAddress _v64_sourceCoordinate)) (_v8_values _v64_sourceCoordinate)))) (fun (_v65_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_firstWeight (_v8_values _v4_firstAddress)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_sourceSize (fun (_v66_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v7_secondWeight (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize
    _v5_secondAddress _v66_sourceCoordinate)) (_v8_values _v66_sourceCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_firstWeight (_v8_values _v4_firstAddress)) _v65_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight (_v8_values _v5_secondAddress))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v67_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v67_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v5_secondAddress _v67_sourceCoordinate))))) (fun (_v68_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v69_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v69_sourceCoordinate)) (_v8_values _v69_sourceCoordinate)))) _v68_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v70_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v7_secondWeight ((fun (_v71_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v71_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v71_sourceCoordinate))) _v70_sourceCoordinate)))) (fun (_v72_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v73_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v73_sourceCoordinate)) (_v8_values _v73_sourceCoordinate)))) _v72_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v3_sourceSize (fun (_v74_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v74_sourceCoordinate)) (_v8_values _v74_sourceCoordinate))) (fun (_v75_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v7_secondWeight ((fun (_v76_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v76_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v76_sourceCoordinate))) _v75_sourceCoordinate))) (fun (_v77_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring _v3_sourceSize _v5_secondAddress _v77_sourceCoordinate) (_v8_values _v77_sourceCoordinate))) (fun
    (_v78_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v79_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v79_sourceCoordinate)) (_v8_values _v79_sourceCoordinate))) _v77_sourceCoordinate) _v78_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress _v77_sourceCoordinate)
    (_v8_values _v77_sourceCoordinate)) ((fun (_v80_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight ((fun
    (_v81_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v81_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v81_sourceCoordinate))) _v80_sourceCoordinate))) _v77_sourceCoordinate) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring _v3_sourceSize _v5_secondAddress _v77_sourceCoordinate) (_v8_values _v77_sourceCoordinate)) (fun
    (_v82_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v7_secondWeight (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress _v77_sourceCoordinate)
    (_v8_values _v77_sourceCoordinate))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    _v82_changedOrdinal))) rfl ((fun (_v83_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v83_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v83_sourceCoordinate))) _v77_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress _v77_sourceCoordinate)
    (_v8_values _v77_sourceCoordinate)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v84_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v84_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v5_secondAddress _v84_sourceCoordinate))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v85_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v85_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v5_secondAddress _v85_sourceCoordinate))))) (fun (_v86_changedOrdinal : _v1_F) => (@Eq _v1_F
    _v86_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v87_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v87_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v5_secondAddress _v87_sourceCoordinate))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_sourceSize (fun (_v88_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight ((fun (_v89_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v89_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v5_secondAddress _v89_sourceCoordinate))) _v88_sourceCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring _v3_sourceSize _v7_secondWeight (fun
    (_v90_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v90_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v90_sourceCoordinate)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight (_v8_values
    _v5_secondAddress)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun
    (_v91_sourceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_values _v91_sourceCoordinate)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring _v3_sourceSize _v5_secondAddress
    _v91_sourceCoordinate)))) (fun (_v92_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_secondWeight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_sourceSize (fun (_v93_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_values _v93_sourceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    _v3_sourceSize _v5_secondAddress _v93_sourceCoordinate))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v7_secondWeight _v92_changedOrdinal))) rfl (_v8_values _v5_secondAddress)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_weightedDelta _v1_F _v2_ring _v3_sourceSize _v8_values
    _v5_secondAddress)))))

opaque midpointSparseSecondLegRestriction (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_sourceTensor : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_F)) (_v4_targetSecondSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstPickedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)) _v4_targetSecondSize)) (_v6_secondPickedCoordinate
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)) _v4_targetSecondSize)) (_v7_firstWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_targetSecondSize)) (_v8_secondWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_targetSecondSize)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_F _v2_ring
    _v3_sourceTensor (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (PSigma.mk
    _v4_targetSecondSize (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v9_firstLeg
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor))) => (fun (_v10_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSecondSize)) => (fun
    (_v11_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v7_firstWeight _v10_secondLeg)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v9_firstLeg (_v5_firstPickedCoordinate
    _v10_secondLeg) _v11_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_secondWeight
    _v10_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v9_firstLeg
    (_v6_secondPickedCoordinate _v10_secondLeg) _v11_thirdLeg)))))))))) :=
  (PSigma.mk (fun (_v12_targetFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) => (fun (_v13_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v12_targetFirst _v13_sourceFirst))) (PSigma.mk (fun (_v14_targetSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSecondSize)) => (fun (_v15_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v14_targetSecond) (_v6_secondPickedCoordinate _v14_targetSecond) (_v7_firstWeight
    _v14_targetSecond) (_v8_secondWeight _v14_targetSecond) _v15_sourceSecond))) (PSigma.mk (fun (_v16_targetThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (fun (_v17_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) _v16_targetThird _v17_sourceThird))) (fun (_v18_targetFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (fun (_v19_targetSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSecondSize)) => (fun
    (_v20_targetThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v21_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v22_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v23_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v21_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v22_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v23_sourceThird))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v21_sourceFirst _v22_sourceSecond
    _v23_sourceThird)))))))) (fun (_v24_changedOrdinal : _v1_F) => (@Eq _v1_F _v24_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v25_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v26_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v27_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v25_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v26_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v27_sourceThird))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v25_sourceFirst _v26_sourceSecond
    _v27_sourceThird)))))))))) rfl (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (PSigma.mk _v4_targetSecondSize (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v28_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (fun (_v29_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSecondSize)) => (fun (_v30_thirdLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v7_firstWeight _v29_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor
    _v28_firstLeg (_v5_firstPickedCoordinate _v29_secondLeg) _v30_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_secondWeight _v29_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v28_firstLeg (_v6_secondPickedCoordinate _v29_secondLeg) _v30_thirdLeg))))))))) _v18_targetFirst
    _v19_targetSecond _v20_targetThird) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (fun (_v31_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v31_sourceSecond) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst
    _v31_sourceSecond _v20_targetThird)))) (fun (_v32_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v33_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v34_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v35_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v33_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v34_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v35_sourceThird))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v33_sourceFirst _v34_sourceSecond
    _v35_sourceThird)))))))) _v32_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (fun (_v36_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v37_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v37_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v36_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v37_sourceFirst _v36_sourceSecond
    _v20_targetThird)))))) (fun (_v38_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v39_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v40_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v41_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v39_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v40_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v41_sourceThird))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v39_sourceFirst _v40_sourceSecond
    _v41_sourceThird)))))))) _v38_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v42_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v43_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v42_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v43_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v42_sourceFirst _v43_sourceSecond
    _v20_targetThird)))))) (fun (_v44_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v45_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v46_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v47_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v45_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v46_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v47_sourceThird))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v45_sourceFirst _v46_sourceSecond
    _v47_sourceThird)))))))) _v44_changedOrdinal)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v48_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v49_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v50_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v48_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v49_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v50_sourceThird))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v48_sourceFirst _v49_sourceSecond
    _v50_sourceThird))))))) (fun (_v51_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v52_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v51_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v52_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v51_sourceFirst _v52_sourceSecond
    _v20_targetThird))))) (fun (_v53_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v54_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v55_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v54_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v55_sourceThird))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v54_sourceSecond
    _v55_sourceThird))))) (fun (_v56_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v56_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v56_sourceSecond
    _v20_targetThird))) (fun (_v57_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v58_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v57_sourceSecond)) ((fun (_v59_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v59_sourceThird)) _v58_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v58_coordinate)))) (fun
    (_v60_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v61_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v57_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v61_coordinate)) ((fun
    (_v62_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst
    _v57_sourceSecond _v62_sourceThird)) _v61_coordinate)))) _v60_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) (fun (_v63_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v57_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v63_coordinate)) ((fun
    (_v64_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst
    _v57_sourceSecond _v64_sourceThird)) _v63_coordinate))) (fun (_v65_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v57_sourceSecond)) ((fun (_v66_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v66_sourceThird)) _v65_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v65_coordinate))) (fun
    (_v67_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v68_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v68_sourceThird)) _v67_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate))) (fun
    (_v69_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v70_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v57_sourceSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v70_coordinate)) ((fun
    (_v71_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst
    _v57_sourceSecond _v71_sourceThird)) _v70_coordinate))) _v67_coordinate) _v69_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate)
    ((fun (_v72_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst
    _v57_sourceSecond _v72_sourceThird)) _v67_coordinate))) (fun (_v73_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun
    (_v74_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) _v20_targetThird _v74_coordinate)) ((fun (_v75_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v75_sourceThird)) _v74_coordinate))) _v67_coordinate) _v73_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate) ((fun (_v76_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v76_sourceThird)) _v67_coordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v77_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v77_sourceThird)) _v67_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate))) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate) ((fun (_v78_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v78_sourceThird)) _v67_coordinate)) (fun (_v79_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate)
    ((fun (_v80_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst
    _v57_sourceSecond _v80_sourceThird)) _v67_coordinate))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond)) _v79_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v81_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v81_sourceThird)) _v67_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate) ((fun (_v82_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v82_sourceThird)) _v67_coordinate)))) ((fun (_v83_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v57_sourceSecond)) ((fun (_v84_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v84_sourceThird)) _v83_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v83_coordinate)))
    _v67_coordinate) (@Eq.ndrec _v1_F ((fun (_v85_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v57_sourceSecond)) ((fun (_v86_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v86_sourceThird)) _v85_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v85_coordinate)))
    _v67_coordinate) (fun (_v87_changedOrdinal : _v1_F) => (@Eq _v1_F _v87_changedOrdinal ((fun (_v88_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v57_sourceSecond)) ((fun (_v89_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v89_sourceThird)) _v88_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v88_coordinate)))
    _v67_coordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v90_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v90_sourceThird)) _v67_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond)) ((fun (_v91_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v91_sourceThird)) _v67_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) _v20_targetThird _v67_coordinate))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond)) ((fun (_v92_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v92_sourceThird)) _v20_targetThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_weightedDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v93_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v57_sourceSecond)) ((fun (_v94_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v53_sourceFirst _v57_sourceSecond
    _v94_sourceThird)) _v93_coordinate))) _v20_targetThird)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (fun (_v95_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v96_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v96_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v95_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v96_sourceFirst _v95_sourceSecond
    _v20_targetThird)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v97_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) => (fun (_v98_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v97_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v98_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v97_sourceFirst _v98_sourceSecond
    _v20_targetThird)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (fun (_v99_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v99_sourceSecond) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst
    _v99_sourceSecond _v20_targetThird)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (fun (_v100_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v101_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v101_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v100_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v101_sourceFirst _v100_sourceSecond
    _v20_targetThird))))) (fun (_v102_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v102_sourceSecond) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst
    _v102_sourceSecond _v20_targetThird))) (fun (_v103_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v104_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v104_sourceFirst)) ((fun (_v105_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v105_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v104_sourceFirst)))) (fun (_v106_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v107_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v108_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v108_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v107_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v108_sourceFirst _v107_sourceSecond
    _v20_targetThird))))) _v103_sourceSecond) _v106_changedOrdinal)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v109_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v109_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v109_sourceFirst _v103_sourceSecond
    _v20_targetThird))) (fun (_v110_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v110_sourceFirst)) ((fun (_v111_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v111_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v110_sourceFirst))) (fun (_v112_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v112_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)) (fun (_v113_changedOrdinal : _v1_F) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v112_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)) ((fun (_v114_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v114_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v112_sourceFirst)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v113_changedOrdinal ((fun (_v115_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v115_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v112_sourceFirst)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v112_sourceFirst)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v112_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond))))) ((fun (_v116_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v116_sourceSecond) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst
    _v116_sourceSecond _v20_targetThird))) _v103_sourceSecond) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v117_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond) ((fun (_v118_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v118_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v117_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v117_coordinate)))) (fun
    (_v119_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v120_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v120_coordinate)) ((fun (_v121_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v121_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v120_coordinate)))) _v119_changedOrdinal)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v122_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v122_coordinate)) ((fun (_v123_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v123_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v122_coordinate))) (fun (_v124_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond) ((fun (_v125_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v125_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v124_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v124_coordinate))) (fun
    (_v126_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v127_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v127_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v126_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate))) (fun
    (_v128_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v129_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v129_coordinate)) ((fun (_v130_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v130_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v129_coordinate))) _v126_coordinate) _v128_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v103_sourceSecond) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate) ((fun (_v131_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v131_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v126_coordinate))) (fun (_v132_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v133_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v133_coordinate)) ((fun (_v134_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v134_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v133_coordinate))) _v126_coordinate) _v132_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v103_sourceSecond) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate) ((fun
    (_v135_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v135_sourceFirst
    _v103_sourceSecond _v20_targetThird)) _v126_coordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v136_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v136_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v126_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate))) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate) ((fun (_v137_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v137_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v126_coordinate)) (fun (_v138_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v103_sourceSecond) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate) ((fun (_v139_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v139_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v126_coordinate))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight
    _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond) _v138_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v140_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v140_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v126_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate) ((fun (_v141_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v141_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v126_coordinate)))) ((fun (_v142_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond) ((fun (_v143_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v143_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v142_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v142_coordinate)))
    _v126_coordinate) (@Eq.ndrec _v1_F ((fun (_v144_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond) ((fun (_v145_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v145_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v144_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v144_coordinate)))
    _v126_coordinate) (fun (_v146_changedOrdinal : _v1_F) => (@Eq _v1_F _v146_changedOrdinal ((fun (_v147_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) _v103_sourceSecond) ((fun (_v148_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v148_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v147_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v147_coordinate)))
    _v126_coordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate
    _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight
    _v19_targetSecond) _v103_sourceSecond) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun
    (_v149_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v149_sourceFirst
    _v103_sourceSecond _v20_targetThird)) _v126_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v103_sourceSecond) ((fun (_v150_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v150_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v126_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v126_coordinate))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v103_sourceSecond) ((fun (_v151_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v151_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v18_targetFirst)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_weightedDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v152_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond)
    (_v6_secondPickedCoordinate _v19_targetSecond) (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond)
    _v103_sourceSecond) ((fun (_v153_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v153_sourceFirst _v103_sourceSecond
    _v20_targetThird)) _v152_coordinate))) _v18_targetFirst)))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (PSigma.mk _v4_targetSecondSize
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v154_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (fun (_v155_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSecondSize)) => (fun (_v156_thirdLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v7_firstWeight _v155_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v154_firstLeg (_v5_firstPickedCoordinate _v155_secondLeg) _v156_thirdLeg))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_secondWeight _v155_secondLeg)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v154_firstLeg (_v6_secondPickedCoordinate
    _v155_secondLeg) _v156_thirdLeg))))))))) _v18_targetFirst _v19_targetSecond _v20_targetThird)
    (midpointSparseRowContractsTwoActualCoordinates _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v19_targetSecond) (_v6_secondPickedCoordinate _v19_targetSecond)
    (_v7_firstWeight _v19_targetSecond) (_v8_secondWeight _v19_targetSecond) (fun (_v157_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst _v157_column
    _v20_targetThird)))))))))))

opaque midpointSparseThirdLegRestriction (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_sourceTensor : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_F)) (_v4_targetThirdSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstPickedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)) _v4_targetThirdSize)) (_v6_secondPickedCoordinate
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)) _v4_targetThirdSize)) (_v7_firstWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_targetThirdSize)) (_v8_secondWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_targetThirdSize)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_F _v2_ring
    _v3_sourceTensor (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (PSigma.mk _v4_targetThirdSize (fun (_v9_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (fun (_v10_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor))) => (fun (_v11_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetThirdSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v7_firstWeight _v11_thirdLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor
    _v9_firstLeg _v10_secondLeg (_v5_firstPickedCoordinate _v11_thirdLeg))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_secondWeight _v11_thirdLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor
    _v9_firstLeg _v10_secondLeg (_v6_secondPickedCoordinate _v11_thirdLeg))))))))))) :=
  (PSigma.mk (fun (_v12_targetFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) => (fun (_v13_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v12_targetFirst _v13_sourceFirst))) (PSigma.mk (fun (_v14_targetSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (fun (_v15_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v14_targetSecond _v15_sourceSecond))) (PSigma.mk (fun (_v16_targetThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetThirdSize)) => (fun (_v17_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v16_targetThird) (_v6_secondPickedCoordinate _v16_targetThird) (_v7_firstWeight _v16_targetThird)
    (_v8_secondWeight _v16_targetThird) _v17_sourceThird))) (fun (_v18_targetFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (fun (_v19_targetSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (fun (_v20_targetThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetThirdSize)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v21_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v22_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) ((fun (_v23_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (fun (_v24_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v21_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v23_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v24_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v21_sourceFirst _v23_sourceSecond _v24_sourceThird)))) _v22_sourceSecond)))))) (fun (_v25_changedOrdinal :
    _v1_F) => (@Eq _v1_F _v25_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v26_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v27_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) ((fun (_v28_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (fun (_v29_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v26_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v28_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v29_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v26_sourceFirst _v28_sourceSecond _v29_sourceThird)))) _v27_sourceSecond)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (PSigma.mk
    _v4_targetThirdSize (fun (_v30_firstLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) => (fun (_v31_secondLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (fun (_v32_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetThirdSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v7_firstWeight _v32_thirdLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor
    _v30_firstLeg _v31_secondLeg (_v5_firstPickedCoordinate _v32_thirdLeg))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_secondWeight _v32_thirdLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor
    _v30_firstLeg _v31_secondLeg (_v6_secondPickedCoordinate _v32_thirdLeg)))))))))) _v18_targetFirst _v19_targetSecond
    _v20_targetThird) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v33_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v33_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst
    _v19_targetSecond _v33_sourceThird)))) (fun (_v34_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v35_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v36_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) ((fun (_v37_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (fun (_v38_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v35_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v37_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v38_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v35_sourceFirst _v37_sourceSecond _v38_sourceThird)))) _v36_sourceSecond)))))) _v34_changedOrdinal))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v39_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v40_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v40_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v39_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v40_sourceFirst _v19_targetSecond _v39_sourceThird)))))) (fun (_v41_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v42_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v43_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) ((fun (_v44_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (fun (_v45_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v42_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v44_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v45_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v42_sourceFirst _v44_sourceSecond _v45_sourceThird)))) _v43_sourceSecond)))))) _v41_changedOrdinal))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v46_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) (fun (_v47_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v46_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v47_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v46_sourceFirst _v19_targetSecond _v47_sourceThird)))))) (fun (_v48_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v49_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v50_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) ((fun (_v51_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (fun (_v52_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v49_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v51_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v52_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v49_sourceFirst _v51_sourceSecond _v52_sourceThird)))) _v50_sourceSecond)))))) _v48_changedOrdinal))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v53_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) (fun (_v54_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v55_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v53_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v55_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v54_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v53_sourceFirst _v55_sourceSecond _v54_sourceThird)))))))) (fun (_v56_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v57_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v58_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) ((fun (_v59_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (fun (_v60_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v57_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v59_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v60_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v57_sourceFirst _v59_sourceSecond _v60_sourceThird)))) _v58_sourceSecond)))))) _v56_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v61_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v62_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) ((fun (_v63_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (fun (_v64_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v61_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v63_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v64_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v61_sourceFirst _v63_sourceSecond _v64_sourceThird)))) _v62_sourceSecond))))) (fun (_v65_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) (fun (_v66_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v67_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v65_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v67_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v66_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v65_sourceFirst _v67_sourceSecond _v66_sourceThird))))))) (fun (_v68_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v69_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (fun (_v70_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v68_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v69_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v70_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v68_sourceFirst _v69_sourceSecond _v70_sourceThird)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v71_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v72_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v71_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v72_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v71_sourceFirst _v19_targetSecond _v72_sourceThird))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v73_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v74_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v75_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v73_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v75_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v74_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v73_sourceFirst _v75_sourceSecond _v74_sourceThird))))))) (fun (_v76_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_F _v3_sourceTensor) (fun (_v77_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v76_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v77_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v76_sourceFirst _v19_targetSecond _v77_sourceThird))))) (fun (_v78_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v79_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v80_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v80_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v79_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v78_sourceFirst _v80_sourceSecond _v79_sourceThird))))) (fun (_v81_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v81_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v78_sourceFirst _v19_targetSecond _v81_sourceThird))) (fun (_v82_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (fun (_v83_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v83_sourceSecond)) ((fun
    (_v84_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst
    _v84_sourceSecond _v82_sourceThird)) _v83_sourceSecond)))) (fun (_v85_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v86_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v86_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v78_sourceFirst _v86_sourceSecond _v82_sourceThird)))) _v85_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v87_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v87_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v78_sourceFirst _v87_sourceSecond _v82_sourceThird))) (fun (_v88_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v88_sourceSecond)) ((fun
    (_v89_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst
    _v89_sourceSecond _v82_sourceThird)) _v88_sourceSecond))) (fun (_v90_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) (fun (_v91_changedOrdinal : _v1_F) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) ((fun (_v92_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v92_sourceSecond
    _v82_sourceThird)) _v90_sourceSecond)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v91_changedOrdinal ((fun (_v93_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v93_sourceSecond
    _v82_sourceThird)) _v90_sourceSecond)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond))) (fun
    (_v94_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) _v94_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird))) (fun (_v95_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond))
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) _v95_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond))) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) (fun (_v96_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) _v96_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)) (fun
    (_v97_changedOrdinal : _v1_F) => (@Eq _v1_F _v97_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v90_sourceSecond)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v78_sourceFirst _v19_targetSecond _v82_sourceThird)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor) (fun (_v98_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) ((fun (_v99_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v99_sourceSecond
    _v82_sourceThird)) _v98_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v98_coordinate)))) (fun
    (_v100_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (fun (_v101_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v101_coordinate)) ((fun
    (_v102_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst
    _v102_sourceSecond _v82_sourceThird)) _v101_coordinate)))) _v100_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) (fun (_v103_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v103_coordinate)) ((fun
    (_v104_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst
    _v104_sourceSecond _v82_sourceThird)) _v103_coordinate))) (fun (_v105_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) ((fun (_v106_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v106_sourceSecond
    _v82_sourceThird)) _v105_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v105_coordinate))) (fun
    (_v107_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    _v3_sourceTensor))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((fun (_v108_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v108_sourceSecond
    _v82_sourceThird)) _v107_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate))) (fun
    (_v109_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v110_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v110_coordinate)) ((fun
    (_v111_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst
    _v111_sourceSecond _v82_sourceThird)) _v110_coordinate))) _v107_coordinate) _v109_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate) ((fun (_v112_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v112_sourceSecond
    _v82_sourceThird)) _v107_coordinate))) (fun (_v113_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v114_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v114_coordinate)) ((fun
    (_v115_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst
    _v115_sourceSecond _v82_sourceThird)) _v114_coordinate))) _v107_coordinate) _v113_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate) ((fun
    (_v116_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst
    _v116_sourceSecond _v82_sourceThird)) _v107_coordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((fun (_v117_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v117_sourceSecond
    _v82_sourceThird)) _v107_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate))) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate) ((fun (_v118_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v118_sourceSecond
    _v82_sourceThird)) _v107_coordinate)) (fun (_v119_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate) ((fun (_v120_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v120_sourceSecond
    _v82_sourceThird)) _v107_coordinate))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) _v119_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v121_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v121_sourceSecond
    _v82_sourceThird)) _v107_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate) ((fun (_v122_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v122_sourceSecond
    _v82_sourceThird)) _v107_coordinate)))) ((fun (_v123_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) ((fun (_v124_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v124_sourceSecond
    _v82_sourceThird)) _v123_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v123_coordinate)))
    _v107_coordinate) (@Eq.ndrec _v1_F ((fun (_v125_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) ((fun (_v126_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v126_sourceSecond
    _v82_sourceThird)) _v125_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v125_coordinate)))
    _v107_coordinate) (fun (_v127_changedOrdinal : _v1_F) => (@Eq _v1_F _v127_changedOrdinal ((fun (_v128_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v82_sourceThird)) ((fun (_v129_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v129_sourceSecond
    _v82_sourceThird)) _v128_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v128_coordinate)))
    _v107_coordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((fun (_v130_sourceSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v130_sourceSecond
    _v82_sourceThird)) _v107_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) ((fun (_v131_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v131_sourceSecond
    _v82_sourceThird)) _v107_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) _v19_targetSecond _v107_coordinate))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) ((fun (_v132_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v132_sourceSecond
    _v82_sourceThird)) _v19_targetSecond)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_weightedDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (fun (_v133_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v78_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v82_sourceThird)) ((fun (_v134_sourceSecond :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v78_sourceFirst _v134_sourceSecond
    _v82_sourceThird)) _v133_coordinate))) _v19_targetSecond)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v135_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v136_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v136_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v135_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v136_sourceFirst _v19_targetSecond _v135_sourceThird))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v137_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (fun (_v138_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v137_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v138_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v137_sourceFirst _v19_targetSecond _v138_sourceThird))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (fun (_v139_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v139_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst
    _v19_targetSecond _v139_sourceThird)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (fun (_v140_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v141_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v141_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v140_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v141_sourceFirst _v19_targetSecond _v140_sourceThird))))) (fun (_v142_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v142_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst
    _v19_targetSecond _v142_sourceThird))) (fun (_v143_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v144_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v144_sourceFirst)) ((fun (_v145_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v145_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v144_sourceFirst)))) (fun (_v146_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v147_sourceThird :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v148_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v148_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v147_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v148_sourceFirst _v19_targetSecond _v147_sourceThird))))) _v143_sourceThird) _v146_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) (fun (_v149_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v149_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v143_sourceThird)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    _v3_sourceTensor _v149_sourceFirst _v19_targetSecond _v143_sourceThird))) (fun (_v150_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v150_sourceFirst)) ((fun (_v151_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v151_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v150_sourceFirst))) (fun (_v152_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v152_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v143_sourceThird)) (fun (_v153_changedOrdinal : _v1_F) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v152_sourceFirst)
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v143_sourceThird)) ((fun (_v154_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v154_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v152_sourceFirst)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v153_changedOrdinal ((fun (_v155_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v155_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v152_sourceFirst)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v143_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v152_sourceFirst))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v152_sourceFirst) (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v143_sourceThird))))) ((fun (_v156_sourceThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v156_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst
    _v19_targetSecond _v156_sourceThird))) _v143_sourceThird) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor) (fun (_v157_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird) ((fun (_v158_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v158_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v157_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v157_coordinate)))) (fun
    (_v159_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v160_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v160_coordinate)) ((fun (_v161_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v161_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v160_coordinate)))) _v159_changedOrdinal)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v162_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v162_coordinate)) ((fun (_v163_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v163_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v162_coordinate))) (fun (_v164_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird) ((fun (_v165_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v165_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v164_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v164_coordinate))) (fun
    (_v166_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v143_sourceThird) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((fun (_v167_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v167_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v166_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate))) (fun
    (_v168_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v169_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v169_coordinate)) ((fun (_v170_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v170_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v169_coordinate))) _v166_coordinate) _v168_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v143_sourceThird) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate) ((fun (_v171_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v171_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v166_coordinate))) (fun (_v172_changedOrdinal : _v1_F) => (@Eq _v1_F ((fun (_v173_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v173_coordinate)) ((fun (_v174_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v174_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v173_coordinate))) _v166_coordinate) _v172_changedOrdinal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v143_sourceThird) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate) ((fun
    (_v175_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v175_sourceFirst
    _v19_targetSecond _v143_sourceThird)) _v166_coordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v143_sourceThird) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((fun (_v176_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v176_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v166_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate))) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate) ((fun (_v177_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v177_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v166_coordinate)) (fun (_v178_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v143_sourceThird) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate) ((fun (_v179_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v179_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v166_coordinate))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor)
    (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird)
    (_v8_secondWeight _v20_targetThird) _v143_sourceThird) _v178_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v180_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v180_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v166_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate) ((fun (_v181_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v181_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v166_coordinate)))) ((fun (_v182_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird) ((fun (_v183_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v183_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v182_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v182_coordinate)))
    _v166_coordinate) (@Eq.ndrec _v1_F ((fun (_v184_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird) ((fun (_v185_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v185_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v184_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v184_coordinate)))
    _v166_coordinate) (fun (_v186_changedOrdinal : _v1_F) => (@Eq _v1_F _v186_changedOrdinal ((fun (_v187_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) _v143_sourceThird) ((fun (_v188_sourceFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v188_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v187_coordinate)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v187_coordinate)))
    _v166_coordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate
    _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight
    _v20_targetThird) _v143_sourceThird) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun
    (_v189_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F _v3_sourceTensor))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v189_sourceFirst
    _v19_targetSecond _v143_sourceThird)) _v166_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v143_sourceThird) ((fun (_v190_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v190_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v166_coordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) _v18_targetFirst _v166_coordinate))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v143_sourceThird) ((fun (_v191_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v191_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v18_targetFirst)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_weightedDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (fun (_v192_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (midpointSparseCoordinateRow _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird)
    (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight _v20_targetThird) (_v8_secondWeight _v20_targetThird)
    _v143_sourceThird) ((fun (_v193_sourceFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v193_sourceFirst _v19_targetSecond
    _v143_sourceThird)) _v192_coordinate))) _v18_targetFirst)))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F _v3_sourceTensor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor) (PSigma.mk _v4_targetThirdSize (fun (_v194_firstLeg
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    _v3_sourceTensor))) => (fun (_v195_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F _v3_sourceTensor))) => (fun (_v196_thirdLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetThirdSize)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v7_firstWeight _v196_thirdLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor
    _v194_firstLeg _v195_secondLeg (_v5_firstPickedCoordinate _v196_thirdLeg)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_secondWeight _v196_thirdLeg)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v194_firstLeg _v195_secondLeg
    (_v6_secondPickedCoordinate _v196_thirdLeg)))))))))) _v18_targetFirst _v19_targetSecond _v20_targetThird)
    (midpointSparseRowContractsTwoActualCoordinates _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    _v3_sourceTensor) (_v5_firstPickedCoordinate _v20_targetThird) (_v6_secondPickedCoordinate _v20_targetThird) (_v7_firstWeight
    _v20_targetThird) (_v8_secondWeight _v20_targetThird) (fun (_v197_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F _v3_sourceTensor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F _v3_sourceTensor _v18_targetFirst _v19_targetSecond
    _v197_column)))))))))))

opaque midpointPhysicalBasisStageRestrictsByItsTwoSparseLegMaps (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_F
    _v2_ring (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (midpointPhysicalStageEvaluation
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_F _v2_ring
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v8_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v9_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v10_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v11_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v11_targetAddress))))) _v9_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstLeg ((fun (_v12_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v12_targetAddress))) _v9_secondLeg) _v10_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v13_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v13_targetAddress))))) _v9_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstLeg ((fun (_v14_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v14_targetAddress)))) _v9_secondLeg) _v10_thirdLeg))))))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v15_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v16_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v17_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v18_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v18_targetAddress))))) _v16_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v15_firstLeg ((fun (_v19_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v19_targetAddress))) _v16_secondLeg) _v17_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v20_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v20_targetAddress))))) _v16_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v15_firstLeg ((fun (_v21_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v21_targetAddress)))) _v16_secondLeg) _v17_thirdLeg)))))))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v22_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v23_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v24_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v25_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v25_targetAddress))))) _v23_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v22_firstLeg ((fun (_v26_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v26_targetAddress))) _v23_secondLeg) _v24_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v27_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v27_targetAddress))))) _v23_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v22_firstLeg ((fun (_v28_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v28_targetAddress)))) _v23_secondLeg) _v24_thirdLeg)))))))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))) (fun (_v36_firstLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v29_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v30_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v31_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v32_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v32_targetAddress))))) _v30_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v29_firstLeg ((fun (_v33_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v33_targetAddress))) _v30_secondLeg) _v31_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v34_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v34_targetAddress))))) _v30_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v29_firstLeg ((fun (_v35_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v35_targetAddress)))) _v30_secondLeg) _v31_thirdLeg)))))))))))) => (fun (_v44_secondLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v37_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v38_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v39_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v40_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v40_targetAddress))))) _v38_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v37_firstLeg ((fun (_v41_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v41_targetAddress))) _v38_secondLeg) _v39_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v42_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v42_targetAddress))))) _v38_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v37_firstLeg ((fun (_v43_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v43_targetAddress)))) _v38_secondLeg) _v39_thirdLeg)))))))))))) => (fun (_v45_thirdLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v46_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))))) => (PSigma.fst (PSigma.snd (PSigma.snd (midpointPhysicalOutputRows _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v46_targetAddress))))) _v45_thirdLeg)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v47_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v48_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v49_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v50_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v50_targetAddress))))) _v48_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v47_firstLeg ((fun (_v51_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v51_targetAddress))) _v48_secondLeg) _v49_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v52_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v52_targetAddress))))) _v48_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v47_firstLeg ((fun (_v53_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v53_targetAddress)))) _v48_secondLeg) _v49_thirdLeg))))))))) _v36_firstLeg _v44_secondLeg ((fun
    (_v54_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (PSigma.fst
    (midpointPhysicalOutputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v54_targetAddress))) _v45_thirdLeg))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun
    (_v55_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalOutputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v55_targetAddress))))) _v45_thirdLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v56_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v57_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v58_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v59_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v59_targetAddress))))) _v57_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v56_firstLeg ((fun (_v60_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v60_targetAddress))) _v57_secondLeg) _v58_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v61_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v61_targetAddress))))) _v57_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v56_firstLeg ((fun (_v62_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v62_targetAddress)))) _v57_secondLeg) _v58_thirdLeg))))))))) _v36_firstLeg _v44_secondLeg ((fun
    (_v63_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (PSigma.fst
    (PSigma.snd (midpointPhysicalOutputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v63_targetAddress)))) _v45_thirdLeg)))))))))) (midpointSparseSecondLegRestriction _v1_F _v2_ring
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (fun (_v64_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v64_targetAddress))) (fun (_v65_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v65_targetAddress)))) (fun (_v66_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v66_targetAddress))))) (fun (_v67_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v67_targetAddress)))))) (midpointSparseThirdLegRestriction _v1_F _v2_ring (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (fun (_v68_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (fun (_v69_secondLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v70_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v71_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v71_targetAddress))))) _v69_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v68_firstLeg ((fun (_v72_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v72_targetAddress))) _v69_secondLeg) _v70_thirdLeg)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v73_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v73_targetAddress))))) _v69_secondLeg) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v68_firstLeg ((fun (_v74_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (PSigma.fst (PSigma.snd
    (midpointPhysicalInputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v74_targetAddress)))) _v69_secondLeg) _v70_thirdLeg))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))) (fun (_v75_targetAddress
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (PSigma.fst
    (midpointPhysicalOutputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v75_targetAddress))) (fun (_v76_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))))) => (PSigma.fst (PSigma.snd (midpointPhysicalOutputRows _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v76_targetAddress)))) (fun (_v77_targetAddress :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (PSigma.fst
    (PSigma.snd (PSigma.snd (midpointPhysicalOutputRows _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v77_targetAddress))))) (fun (_v78_targetAddress : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))))) => (PSigma.snd (PSigma.snd (PSigma.snd (midpointPhysicalOutputRows _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v78_targetAddress)))))))

theorem midpointBooleanCutReflectsItsBounds (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (And (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left) _v2_right) → ((midpointBelowCut _v1_left _v2_right) = true))
    : Prop) (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_right _v1_left) → ((midpointBelowCut _v1_left _v2_right) =
    false)) : Prop)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v4_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    (And (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_trialBound) _v4_argument) → ((midpointBelowCut _v3_trialBound _v4_argument) = true)) : Prop)
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_argument _v3_trialBound) → ((midpointBelowCut _v3_trialBound
    _v4_argument) = false)) : Prop)))) (fun (_v5_rightOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_trialBound)
    → ((midpointBelowCut rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_trialBound) = true)) : Prop)
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_trialBound rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) →
    ((midpointBelowCut rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_trialBound) = false)) : Prop))) (And.intro (fun
    (_v7_impossible : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim
    (false = true) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v7_impossible)))) (fun (_v8_weak : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl)) (fun
    (_v9_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_previousTrial : (And
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_previousTrialBound) → ((midpointBelowCut
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_previousTrialBound) = true)) : Prop)
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v9_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → ((midpointBelowCut
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_previousTrialBound) = false)) : Prop))) => (And.intro (fun
    (_v11_strict : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound))) => rfl) (fun (_v12_impossible : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim (true = false)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v12_impossible))))))) _v5_rightOrdinal)) (fun (_v13_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial : (∀ (_v14_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (And (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) _v14_argument) → ((midpointBelowCut
    _v13_previousTrialBound _v14_argument) = true)) : Prop) (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v14_argument
    _v13_previousTrialBound) → ((midpointBelowCut _v13_previousTrialBound _v14_argument) = false)) : Prop)))) => (fun
    (_v16_rightOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v17_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound)) _v17_trialBound) → ((midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound) _v17_trialBound) = true)) : Prop) (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v17_trialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound)) → ((midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) _v17_trialBound) = false)) : Prop)))
    (And.intro (fun (_v18_impossible : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim (false = true)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound)) _v18_impossible)))) (fun (_v19_weak : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound))) => rfl)) (fun (_v20_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v21_previousTrial : (And (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound)) _v20_previousTrialBound) → ((midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound) _v20_previousTrialBound) = true)) : Prop) (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound)) → ((midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) _v20_previousTrialBound) = false)) : Prop)))
    => (And.intro (fun (_v22_strict : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound))) => ((And.left
    (_v15_previousTrial _v20_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) _v20_previousTrialBound _v22_strict))) (fun
    (_v23_weak : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v20_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound))) => ((And.right
    (_v15_previousTrial _v20_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    _v20_previousTrialBound _v13_previousTrialBound _v23_weak)))))) _v16_rightOrdinal)))) _v1_left) _v2_right)

def midpointSourceCoefficientBetweenProfiles (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middlePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v7_secondAddress : (PSigma (fun (_v6_firstValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool)))
    (_v9_thirdAddress : (PSigma (fun (_v8_firstValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middlePredecessor) (midpointPhysicalOrdinalOrInactiveSlot _v4_middlePredecessor (PSigma.fst _v7_secondAddress))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middlePredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middlePredecessor) (PSigma.fst _v9_thirdAddress)))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse (PSigma.snd _v7_secondAddress) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse (PSigma.snd _v9_thirdAddress)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))

def midpointFourSparseTermsAtPhysicalCoordinates (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) (_v8_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v9_secondIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) (_v10_thirdIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))))))

def midpointHighQuotientInputProfileAt (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_ordinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PSigma (fun (_v6_firstValue : (PSigma (fun (_v5_firstValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v8_firstValue : (PSigma (fun (_v7_firstValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v9_firstValue : _v1_F) => _v1_F)))))) :=
  (PSigma.mk (PSigma.mk (midpointRemoveOrdinalPrefix _v3_radius _v4_ordinal) true) (PSigma.mk (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))

theorem midpointLongInputIsMiddlePlusRadius (_v1_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_shorterPredecessor _v2_radius)) _v2_radius) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_shorterPredecessor
    _v2_radius) _v2_radius))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_shorterPredecessor _v2_radius) _v2_radius)

theorem midpointOrdinalPrefixCancels (_v1_prefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_equalExtended : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix _v2_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix _v3_right))) : (_v2_left = _v3_right) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_argument : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_trialBound _v2_left) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_trialBound _v3_right))), (_v2_left =
    _v3_right))) (fun (_v7_equalSums : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_left) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_right))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_left) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_left
    _v8_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_left) (fun
    (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_left))) rfl _v2_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v2_left)) _v3_right (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_right) (fun (_v10_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_left)
    _v10_rewriteNatural)) _v7_equalSums _v3_right (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_right)))) (fun
    (_v11_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_previousTrial : (∀ (_v12_argument :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_previousTrialBound _v2_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_previousTrialBound _v3_right))), (_v2_left = _v3_right))) => (fun
    (_v14_equalSums : ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound) _v2_left) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound) _v3_right))) => (_v13_previousTrial
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_injective (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v11_previousTrialBound _v2_left) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_previousTrialBound _v3_right)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound) _v3_right) (fun (_v15_changedOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v11_previousTrialBound _v2_left)) _v15_changedOrdinal)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound) _v2_left) (fun (_v16_changedOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_previousTrialBound _v2_left)) _v16_changedOrdinal)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound) _v2_left) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound) _v2_left))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_previousTrialBound _v2_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v11_previousTrialBound _v2_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound) _v3_right) _v14_equalSums) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_previousTrialBound _v3_right))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v11_previousTrialBound _v3_right))))))) _v1_prefix) _v4_equalExtended)

theorem midpointDeltaIsInvariantUnderACommonPrefix (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_prefix :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_leftOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_rightOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((midpointOrdinalDelta _v1_F _v2_ring _v4_leftOrdinal
    _v5_rightOrdinal) = (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix
    _v4_leftOrdinal) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal))) :=
  (xmlSumElim% ((fun (_v6_ordinalEqual : (_v4_leftOrdinal = _v5_rightOrdinal)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun (_v7_changedOrdinal : _v1_F) => (@Eq _v1_F
    (midpointOrdinalDelta _v1_F _v2_ring _v4_leftOrdinal _v5_rightOrdinal) _v7_changedOrdinal)) (xmlSumRec% ((fun
    (_v10_branchEvidence : (xmlCoproduct% ((_v4_leftOrdinal = _v5_rightOrdinal)) ((((_v4_leftOrdinal = _v5_rightOrdinal) → False)
    : Prop)))) => ((xmlSumElim% ((fun (_v11_ordinalEqual : (_v4_leftOrdinal = _v5_rightOrdinal)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v12_ordinalDifferent : (((_v4_leftOrdinal =
    _v5_rightOrdinal) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (_v10_branchEvidence)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v4_leftOrdinal _v5_rightOrdinal)) ((fun (_v8_leftEvidence
    : (_v4_leftOrdinal = _v5_rightOrdinal)) => rfl)) ((fun (_v9_rightEvidence : (((_v4_leftOrdinal = _v5_rightOrdinal) → False) :
    Prop)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (_v9_rightEvidence _v6_ordinalEqual)))))
    (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) (fun (_v13_changedOrdinal : _v1_F) => (@Eq
    _v1_F _v13_changedOrdinal (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix
    _v4_leftOrdinal) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (xmlSumRec% ((fun (_v17_branchEvidence : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v18_ordinalEqual : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v19_ordinalDifferent :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v17_branchEvidence)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_prefix _v4_leftOrdinal) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal))) ((fun
    (_v14_leftEvidence : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal))) => rfl)) ((fun (_v15_rightEvidence :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (_v15_rightEvidence (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_leftOrdinal (fun
    (_v16_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_prefix _v4_leftOrdinal) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v16_rewriteNatural))) rfl
    _v5_rightOrdinal _v6_ordinalEqual)))))))))) ((fun (_v20_ordinalDifferent : (((_v4_leftOrdinal = _v5_rightOrdinal) → False) :
    Prop)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun (_v21_changedOrdinal :
    _v1_F) => (@Eq _v1_F (midpointOrdinalDelta _v1_F _v2_ring _v4_leftOrdinal _v5_rightOrdinal) _v21_changedOrdinal)) (xmlSumRec%
    ((fun (_v24_branchEvidence : (xmlCoproduct% ((_v4_leftOrdinal = _v5_rightOrdinal)) ((((_v4_leftOrdinal = _v5_rightOrdinal) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v25_ordinalEqual : (_v4_leftOrdinal = _v5_rightOrdinal)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v26_ordinalDifferent : (((_v4_leftOrdinal =
    _v5_rightOrdinal) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (_v24_branchEvidence)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v4_leftOrdinal _v5_rightOrdinal)) ((fun (_v22_leftEvidence
    : (_v4_leftOrdinal = _v5_rightOrdinal)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v20_ordinalDifferent _v22_leftEvidence)))) ((fun
    (_v23_rightEvidence : (((_v4_leftOrdinal = _v5_rightOrdinal) → False) : Prop)) => rfl))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) (fun (_v27_changedOrdinal : _v1_F) => (@Eq
    _v1_F _v27_changedOrdinal (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix
    _v4_leftOrdinal) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (xmlSumRec% ((fun (_v31_branchEvidence : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v32_ordinalEqual : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v33_ordinalDifferent :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v31_branchEvidence)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_prefix _v4_leftOrdinal) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal))) ((fun
    (_v28_leftEvidence : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) ((fun (_v29_extendedEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal))) => (_v20_ordinalDifferent
    (midpointOrdinalPrefixCancels _v3_prefix _v4_leftOrdinal _v5_rightOrdinal _v29_extendedEquality))) _v28_leftEvidence)))) ((fun
    (_v30_rightEvidence : ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v4_leftOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_prefix _v5_rightOrdinal)) → False) : Prop)) => rfl)))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v4_leftOrdinal _v5_rightOrdinal)))

theorem midpointPrefixOrderCancellation (_v1_prefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_bound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix _v2_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix _v3_right))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_left _v3_right) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_trialBound _v2_left) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_trialBound _v3_right))), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_left _v3_right))) (fun (_v7_bound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_left) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_right))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_right) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_left
    _v8_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_left) (fun
    (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v9_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_right))) _v7_bound _v2_left (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v2_left)) _v3_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_right))) (fun (_v10_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previousTrial : (∀ (_v11_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_previousTrialBound
    _v2_left) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_previousTrialBound _v3_right))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_left _v3_right))) => (fun (_v13_bound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound) _v2_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound) _v3_right))) => (_v12_previousTrial (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_previousTrialBound _v2_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_previousTrialBound _v3_right) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound) _v3_right) (fun (_v14_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v10_previousTrialBound _v2_left)) _v14_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound) _v2_left) (fun (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v15_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound) _v3_right))) _v13_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v10_previousTrialBound _v2_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v10_previousTrialBound _v2_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v10_previousTrialBound _v3_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v10_previousTrialBound
    _v3_right))))))) _v1_prefix) _v4_bound)

theorem midpointRemovingPrefixPreservesOrdinal (_v1_prefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_ordinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_withinOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v1_prefix _v2_ordinal)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix (midpointRemoveOrdinalPrefix
    _v1_prefix _v2_ordinal)) = _v2_ordinal) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v5_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v6_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_trialBound _v5_argument)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_trialBound (midpointRemoveOrdinalPrefix _v4_trialBound _v5_argument)) =
    _v5_argument)))) (fun (_v7_larger : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_bound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_larger)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v7_larger))) (fun (_v9_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previousTrial : (∀ (_v10_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v11_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v9_previousTrialBound _v10_argument)), ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_previousTrialBound
    (midpointRemoveOrdinalPrefix _v9_previousTrialBound _v10_argument)) = _v10_argument)))) => (fun (_v13_larger :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v14_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v15_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_trialBound)), ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) (midpointRemoveOrdinalPrefix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_trialBound)) = _v14_trialBound))) (fun
    (_v16_impossible : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) (midpointRemoveOrdinalPrefix (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v16_impossible)))) (fun
    (_v17_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v19_previousTrial : (∀ (_v18_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v17_previousTrialBound)), ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) (midpointRemoveOrdinalPrefix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v17_previousTrialBound)) =
    _v17_previousTrialBound))) => (fun (_v20_bound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_previousTrialBound (midpointRemoveOrdinalPrefix _v9_previousTrialBound
    _v17_previousTrialBound))) (fun (_v21_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) (midpointRemoveOrdinalPrefix
    _v9_previousTrialBound _v17_previousTrialBound)) _v21_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add
    _v9_previousTrialBound (midpointRemoveOrdinalPrefix _v9_previousTrialBound _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_previousTrialBound
    (midpointRemoveOrdinalPrefix _v9_previousTrialBound _v17_previousTrialBound)) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v9_previousTrialBound (midpointRemoveOrdinalPrefix _v9_previousTrialBound _v17_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_rewriteNatural))) rfl _v17_previousTrialBound (_v12_previousTrial
    _v17_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v9_previousTrialBound
    _v17_previousTrialBound _v20_bound))))))) _v13_larger)))) _v1_prefix) _v2_ordinal _v3_withinOrdinal)

theorem midpointRemovingPrefixKeepsTheTightBound (_v1_prefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_ordinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_shorterBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_prefixFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_prefix _v2_ordinal)) (_v5_inside :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_ordinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix _v3_shorterBound))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (midpointRemoveOrdinalPrefix _v1_prefix _v2_ordinal)) _v3_shorterBound) :=
  (midpointPrefixOrderCancellation _v1_prefix (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (midpointRemoveOrdinalPrefix
    _v1_prefix _v2_ordinal)) _v3_shorterBound (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_ordinal) (fun (_v6_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix _v3_shorterBound))) _v5_inside
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (midpointRemoveOrdinalPrefix _v1_prefix _v2_ordinal))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (midpointRemoveOrdinalPrefix _v1_prefix _v2_ordinal))) (fun (_v7_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (midpointRemoveOrdinalPrefix _v1_prefix _v2_ordinal))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_ordinal) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix
    (midpointRemoveOrdinalPrefix _v1_prefix _v2_ordinal))) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (midpointRemoveOrdinalPrefix _v1_prefix _v2_ordinal))) _v8_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_prefix (midpointRemoveOrdinalPrefix _v1_prefix _v2_ordinal))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_ordinal) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix
    (midpointRemoveOrdinalPrefix _v1_prefix _v2_ordinal)) (fun (_v9_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_prefix
    (midpointRemoveOrdinalPrefix _v1_prefix _v2_ordinal))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_rewriteNatural))) rfl _v2_ordinal (midpointRemovingPrefixPreservesOrdinal _v1_prefix _v2_ordinal _v4_prefixFits))))))

theorem midpointClippedOrdinalReadsExactlyWhenInRange (_v1_lastOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_ordinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inside :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_ordinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal))) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastOrdinal) (midpointPhysicalOrdinalOrInactiveSlot _v1_lastOrdinal _v2_ordinal)) = _v2_ordinal) :=
  (xmlSumRec% ((fun (_v6_branchEvidence : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_ordinal) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastOrdinal))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastOrdinal) _v2_ordinal)))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal) (xmlSumElim% ((fun (_v7_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_ordinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal) _v2_ordinal _v7_ordinalEqual))) ((fun
    (_v8_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal) _v2_ordinal)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_lastOrdinal))) (_v6_branchEvidence))) = _v2_ordinal)))
    ((midpointDecideNaturalCut _v2_ordinal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal))) ((fun
    (_v4_leftEvidence : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_ordinal) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal) _v2_ordinal _v4_leftEvidence))) ((fun
    (_v5_rightEvidence : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal) _v2_ordinal)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastOrdinal) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_lastOrdinal)) = _v2_ordinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v2_ordinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_ordinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastOrdinal) _v2_ordinal _v3_inside _v5_rightEvidence))))))

theorem midpointSourceAlignedBetweenInRangePositions (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_oldSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v6_secondOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_thirdOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_secondInRange : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_oldSecondPredecessor))) (_v9_thirdInRange :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor)))) (_v10_lane : Bool) : ((midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor _v4_oldSecondPredecessor _v5_firstIndex (PSigma.mk _v6_secondOrdinal _v10_lane) (PSigma.mk
    _v7_thirdOrdinal _v10_lane)) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex))) _v6_secondOrdinal) _v7_thirdOrdinal)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex))) _v6_secondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) (fun (_v11_changedOrdinal : _v1_F) => (@Eq _v1_F
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor _v4_oldSecondPredecessor _v5_firstIndex
    (PSigma.mk _v6_secondOrdinal _v10_lane) (PSigma.mk _v7_thirdOrdinal _v10_lane)) _v11_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_oldSecondPredecessor) (midpointPhysicalOrdinalOrInactiveSlot _v4_oldSecondPredecessor _v6_secondOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) (fun (_v12_changedOrdinal : _v1_F) => (@Eq _v1_F
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor _v4_oldSecondPredecessor _v5_firstIndex
    (PSigma.mk _v6_secondOrdinal _v10_lane) (PSigma.mk _v7_thirdOrdinal _v10_lane)) _v12_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_oldSecondPredecessor) (midpointPhysicalOrdinalOrInactiveSlot _v4_oldSecondPredecessor _v6_secondOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun
    (_v13_changedOrdinal : _v1_F) => (@Eq _v1_F (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    _v4_oldSecondPredecessor _v5_firstIndex (PSigma.mk _v6_secondOrdinal _v10_lane) (PSigma.mk _v7_thirdOrdinal _v10_lane))
    _v13_changedOrdinal)) (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v10_lane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v10_lane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v14_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_oldSecondPredecessor) (midpointPhysicalOrdinalOrInactiveSlot _v4_oldSecondPredecessor _v6_secondOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v10_lane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v10_lane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_oldSecondPredecessor) (midpointPhysicalOrdinalOrInactiveSlot _v4_oldSecondPredecessor _v6_secondOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) _v14_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring) (xmlSumRec% ((fun (_v17_branchEvidence : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v10_lane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v10_lane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v10_lane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v10_lane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) → False) :
    Prop)))) => ((xmlSumElim% ((fun (_v18_ordinalEqual : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v10_lane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v10_lane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) ((fun (_v19_ordinalDifferent : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v10_lane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v10_lane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v17_branchEvidence)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v10_lane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v10_lane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((fun (_v15_leftEvidence :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v10_lane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v10_lane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => rfl))
    ((fun (_v16_rightEvidence : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v10_lane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v10_lane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (_v16_rightEvidence rfl))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_oldSecondPredecessor) (midpointPhysicalOrdinalOrInactiveSlot _v4_oldSecondPredecessor _v6_secondOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_oldSecondPredecessor) (midpointPhysicalOrdinalOrInactiveSlot _v4_oldSecondPredecessor _v6_secondOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex))) _v6_secondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_oldSecondPredecessor) (midpointPhysicalOrdinalOrInactiveSlot _v4_oldSecondPredecessor _v6_secondOrdinal)) (fun
    (_v20_changedOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_oldSecondPredecessor) (midpointPhysicalOrdinalOrInactiveSlot _v4_oldSecondPredecessor _v6_secondOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex))) _v20_changedOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))))) rfl _v6_secondOrdinal (midpointClippedOrdinalReadsExactlyWhenInRange
    _v4_oldSecondPredecessor _v6_secondOrdinal _v8_secondInRange)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex))) _v6_secondOrdinal) _v7_thirdOrdinal) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor)) (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_oldSecondPredecessor) _v7_thirdOrdinal)) (fun (_v21_changedOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex))) _v6_secondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_oldSecondPredecessor))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_oldSecondPredecessor) _v7_thirdOrdinal)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_firstIndex))) _v6_secondOrdinal) _v21_changedOrdinal))) rfl
    _v7_thirdOrdinal (midpointClippedOrdinalReadsExactlyWhenInRange (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_oldSecondPredecessor) _v7_thirdOrdinal _v9_thirdInRange)))

theorem midpointLongOutputSecondPickReadsItsShiftedConvolution (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v7_oldSecondOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_longerOutputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))))
    (_v9_oldSecondOrdinalFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_oldSecondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) = (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) :=
  (Or.elim (rdpc.MatrixMultiplicationExponent.FiniteData.natCompareLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) _v5_radius) (fun (_v10_belowShift :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    _v5_radius)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun
    (_v11_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) _v11_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) (fun (_v12_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) _v12_changedOrdinal)) (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v13_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v13_changedOrdinal
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec Bool (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius) (fun (_v14_changedOrdinal : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v14_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)))) rfl true ((And.left (midpointBooleanCutReflectsItsBounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius)) _v10_belowShift))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true)))) (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    (fun (_v15_changedOrdinal : _v1_F) => (@Eq _v1_F _v15_changedOrdinal (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (midpointDeltaOnDifferentOrdinals _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (fun (_v16_coefficientOutside : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) => (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v10_belowShift (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius) (fun
    (_v17_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius _v17_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)) (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius
    _v18_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v16_coefficientOutside)))))))) (fun (_v19_pastShift : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) => (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) (midpointRemoveOrdinalPrefix
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) (fun (_v20_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) _v20_changedOrdinal)) (@Eq.ndrec _v1_F (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true)) (fun (_v21_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) _v21_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) (fun (_v22_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) _v22_changedOrdinal)) (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v23_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v23_changedOrdinal
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (@Eq.ndrec Bool (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius) (fun (_v24_changedOrdinal : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v24_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)))) rfl false ((And.right (midpointBooleanCutReflectsItsBounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v5_radius)) _v19_pastShift))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal true) (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    true)))) (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) (midpointSourceAlignedBetweenInRangePositions _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex _v7_oldSecondOrdinal
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex)) _v9_oldSecondOrdinalFits (midpointRemovingPrefixKeepsTheTightBound
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) _v19_pastShift (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) (fun
    (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    _v25_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))) (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) _v5_radius) (fun
    (_v27_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))) _v27_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v5_radius)) (fun
    (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) _v5_radius) _v28_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v5_radius) (fun
    (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius) _v5_radius))))))) true)) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex)) (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex)))) (fun (_v30_changedOrdinal : _v1_F) => (@Eq _v1_F (midpointOrdinalDelta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) (midpointRemoveOrdinalPrefix
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) _v30_changedOrdinal)) (midpointDeltaIsInvariantUnderACommonPrefix _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) (midpointRemoveOrdinalPrefix
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex)))) (fun (_v31_changedOrdinal : _v1_F) => (@Eq _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex)))) _v31_changedOrdinal)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)) (fun (_v32_changedOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex)))) (midpointOrdinalDelta _v1_F _v2_ring _v32_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) (fun (_v33_changedOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F
    (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex)))) (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) _v5_radius)
    _v33_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (midpointRemovingPrefixPreservesOrdinal _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v19_pastShift)))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointBasis

end
