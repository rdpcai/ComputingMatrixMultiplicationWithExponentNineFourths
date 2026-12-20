import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointBasis.Part1

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointBasis

def midpointLongQuotientOutputProfileAt (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_longerOutput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) : (PSigma (fun
    (_v8_firstValue : (PSigma (fun (_v7_firstValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun
    (_v10_firstValue : (PSigma (fun (_v9_firstValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun
    (_v11_firstValue : _v1_F) => _v1_F)))))) :=
  (PSigma.mk (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v6_longerOutput) false) (PSigma.mk (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v6_longerOutput))
    true) (PSigma.mk (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v6_longerOutput) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v6_longerOutput)
    _v5_radius) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))))

theorem midpointMiddleInputIsShortPlusRadius (_v1_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterPredecessor) _v2_radius) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_shorterPredecessor _v2_radius))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v1_shorterPredecessor _v2_radius)

theorem midpointSourceVanishesFromSecondLaneToFirst (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_oldSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v6_secondOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_thirdOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor _v4_oldSecondPredecessor _v5_firstIndex (PSigma.mk _v6_secondOrdinal true) (PSigma.mk _v7_thirdOrdinal
    false)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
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
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v8_changedOrdinal : _v1_F) => (@Eq _v1_F (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    _v4_oldSecondPredecessor _v5_firstIndex (PSigma.mk _v6_secondOrdinal true) (PSigma.mk _v7_thirdOrdinal false))
    _v8_changedOrdinal)) (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v9_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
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
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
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
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) _v9_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (xmlSumRec% ((fun (_v13_branchEvidence : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) → False) :
    Prop)))) => ((xmlSumElim% ((fun (_v14_ordinalEqual : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) ((fun (_v15_ordinalDifferent : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v13_branchEvidence)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((fun (_v10_leftEvidence :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) ((fun (_v11_oppositeLanes :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v11_oppositeLanes)) _v10_leftEvidence)))) ((fun (_v12_rightEvidence :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) → False) :
    Prop)) => rfl)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring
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

theorem midpointPhysicalHighQuotientBlockIsLongConvolution (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v7_longerInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) (_v8_longerOutput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) (_v9_upperSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutput))) :=
  (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput))) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutput)) (fun (_v10_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))) _v10_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (fun (_v11_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))) _v11_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))) (fun (_v12_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))) _v12_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))) (fun (_v13_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))) _v13_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))))) (fun (_v14_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))))) _v14_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))) (fun (_v15_changedOrdinal : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v15_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd
    (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) (fun (_v16_changedOrdinal : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) _v16_changedOrdinal))) rfl (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v17_changedOrdinal : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) _v17_changedOrdinal)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) (fun (_v18_changedOrdinal : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) _v18_changedOrdinal)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (fun (_v19_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v19_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))) rfl
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (fun (_v20_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) _v20_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))))))) (fun (_v21_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) _v21_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (fun (_v22_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) _v22_changedOrdinal))) rfl (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v23_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) _v23_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (fun (_v24_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) _v24_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (fun (_v25_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v25_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))) rfl
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) (fun (_v26_changedOrdinal :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))) _v26_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (fun (_v27_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v27_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v28_changedOrdinal : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) _v28_changedOrdinal)) (@Eq.ndrec _v1_F (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (fun (_v29_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) _v29_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (midpointSourceVanishesFromSecondLaneToFirst _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))))) (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput))) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutput)) (midpointLongOutputSecondPickReadsItsShiftedConvolution _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_firstIndex (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) _v8_longerOutput (midpointRemovingPrefixKeepsTheTightBound _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (fun (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius _v30_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius
    _v31_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (midpointMiddleInputIsShortPlusRadius _v4_shorterSidePredecessor _v5_radius))
    _v9_upperSide) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) (fun
    (_v32_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) _v32_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (fun (_v33_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v33_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v5_radius) (fun
    (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) _v34_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (midpointLongInputIsMiddlePlusRadius _v4_shorterSidePredecessor _v5_radius)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutput)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    _v5_radius) (fun (_v35_changedOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F (midpointOrdinalDelta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutput))
    (midpointOrdinalDelta _v1_F _v2_ring _v35_changedOrdinal (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutput)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) _v5_radius)) (fun (_v36_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    _v5_radius) _v36_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))
    _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) _v5_radius) (fun (_v37_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))
    _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v37_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput))) (fun (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))
    _v5_radius) _v38_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (midpointRemoveOrdinalPrefix
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)
    (midpointRemovingPrefixPreservesOrdinal _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (fun (_v39_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius _v39_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (fun (_v40_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius
    _v40_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (midpointMiddleInputIsShortPlusRadius _v4_shorterSidePredecessor _v5_radius))
    _v9_upperSide)))))))

def midpointKernelOutputProfileAt (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_stageValue : _v1_F) (_v4_ordinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PSigma (fun (_v6_firstValue :
    (PSigma (fun (_v5_firstValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v8_firstValue :
    (PSigma (fun (_v7_firstValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v9_firstValue :
    _v1_F) => _v1_F)))))) :=
  (PSigma.mk (PSigma.mk _v4_ordinal true) (PSigma.mk (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false)
    (PSigma.mk _v3_stageValue (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))

theorem midpointPhysicalHighQuotientToKernelIsTheLinearCrossTerm (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) (_v8_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v9_longerInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) (_v10_shorterOutput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) (_v11_upperSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue
    (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) _v5_radius)))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))) (fun (_v12_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v12_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_stageValue (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) (fun (_v13_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v13_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v14_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v14_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (fun (_v15_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointHighQuotientInputProfileAt _v1_F _v2_ring _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v15_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))))) (fun (_v16_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))))) _v16_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (fun (_v17_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    _v17_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (fun (_v18_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) _v18_changedOrdinal))) rfl (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v19_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    _v19_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (fun (_v20_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    _v20_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (fun (_v21_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v21_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))))
    rfl (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (fun (_v22_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))
    _v22_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))) (fun (_v23_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    _v23_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))) (fun (_v24_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    _v24_changedOrdinal))) rfl (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v25_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))) _v25_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))) (fun (_v26_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))) _v26_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (fun (_v27_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    _v27_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt
    _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))))) rfl (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)))))) (fun (_v28_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    _v28_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput)))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (fun (_v29_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_stageValue (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) _v29_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))) (@Eq.ndrec _v1_F (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput) true))
    (fun (_v30_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_stageValue (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)) true)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue _v30_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)) (midpointSourceAlignedBetweenInRangePositions _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    (midpointRemovingPrefixKeepsTheTightBound _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v5_radius) (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius
    _v31_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor)) (fun (_v32_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius _v32_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (midpointMiddleInputIsShortPlusRadius _v4_shorterSidePredecessor _v5_radius))
    _v11_upperSide) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) (fun
    (_v33_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)) _v33_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (fun (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v34_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v5_radius) (fun
    (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) _v35_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (midpointLongInputIsMiddlePlusRadius _v4_shorterSidePredecessor _v5_radius)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v5_radius) (fun
    (_v36_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v36_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor) _v5_radius)) (fun (_v37_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v5_radius) _v37_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor) _v5_radius) (fun
    (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius))))) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_stageValue (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) _v5_radius))) (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)) (fun (_v39_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_stageValue _v39_changedOrdinal))) rfl (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    _v5_radius)) (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))) (fun
    (_v40_changedOrdinal : _v1_F) => (@Eq _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)) _v40_changedOrdinal)) (midpointDeltaIsInvariantUnderACommonPrefix _v1_F
    _v2_ring _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    _v5_radius)) (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))) (fun (_v41_changedOrdinal : _v1_F) => (@Eq _v1_F (midpointOrdinalDelta
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))) _v41_changedOrdinal)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (fun (_v42_changedOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq _v1_F (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))
    (midpointOrdinalDelta _v1_F _v2_ring _v42_changedOrdinal (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    _v5_radius) (fun (_v43_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) _v43_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)) _v5_radius)) (fun (_v44_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)))
    _v5_radius) _v44_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)) _v5_radius) (fun (_v45_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) _v45_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput))) (fun (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    _v5_radius) _v46_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (midpointRemoveOrdinalPrefix
    _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)
    (midpointRemovingPrefixPreservesOrdinal _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (fun (_v47_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius _v47_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (fun (_v48_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_radius
    _v48_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (midpointMiddleInputIsShortPlusRadius _v4_shorterSidePredecessor _v5_radius))
    _v11_upperSide))))))) (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) _v5_radius)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)) (fun (_v49_changedOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_longerInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))
    (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v9_longerInput))
    _v49_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))

def midpointKernelInputProfileAt (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_stageValue : _v1_F) (_v5_stageUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v4_stageValue)) (_v6_ordinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PSigma (fun (_v8_firstValue : (PSigma (fun (_v7_firstValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v10_firstValue : (PSigma (fun (_v9_firstValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v11_firstValue : _v1_F) => _v1_F)))))) :=
  (PSigma.mk (PSigma.mk _v6_ordinal true) (PSigma.mk (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_ordinal
    _v3_radius) false) (PSigma.mk (PSigma.fst _v5_stageUnit) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (PSigma.fst _v5_stageUnit)))))

theorem midpointKernelScalingRetainsItsCoefficient (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_stageValue : _v1_F) (_v4_stageUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v3_stageValue)) (_v5_coefficient : _v1_F) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst _v4_stageUnit) _v3_stageValue) _v5_coefficient) = _v5_coefficient) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v5_coefficient) (fun (_v6_changedOrdinal : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v4_stageUnit) _v3_stageValue)
    _v5_coefficient) _v6_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst _v4_stageUnit) _v3_stageValue) (fun (_v7_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v4_stageUnit) _v3_stageValue) _v5_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v7_changedOrdinal _v5_coefficient))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (PSigma.snd _v4_stageUnit)) _v5_coefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring
    _v5_coefficient))

theorem midpointSourceVanishesFromFirstLaneToSecond (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_oldSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v6_secondOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_thirdOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor _v4_oldSecondPredecessor _v5_firstIndex (PSigma.mk _v6_secondOrdinal false) (PSigma.mk _v7_thirdOrdinal
    true)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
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
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v8_changedOrdinal : _v1_F) => (@Eq _v1_F (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    _v4_oldSecondPredecessor _v5_firstIndex (PSigma.mk _v6_secondOrdinal false) (PSigma.mk _v7_thirdOrdinal true))
    _v8_changedOrdinal)) (@Eq.ndrec _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v9_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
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
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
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
    _v4_oldSecondPredecessor) _v7_thirdOrdinal))) _v9_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (xmlSumRec% ((fun (_v14_branchEvidence : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) → False) :
    Prop)))) => ((xmlSumElim% ((fun (_v15_ordinalEqual : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) ((fun (_v16_ordinalDifferent : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v14_branchEvidence)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse false
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse true (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((fun (_v10_leftEvidence :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) ((fun (_v11_oppositeLanes :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v12_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v11_oppositeLanes))) _v10_leftEvidence)))) ((fun (_v13_rightEvidence :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse true
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) → False) :
    Prop)) => rfl)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring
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

theorem midpointPhysicalKernelBlockIsTheShortConvolution (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) (_v8_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v9_shorterInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v10_shorterOutput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))) :=
  (@Eq.ndrec _v1_F (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true)) (fun (_v11_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v11_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit) _v6_stageValue)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (fun (_v12_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v12_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (fun (_v13_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v13_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true)))) (fun (_v14_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v14_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))))) (fun (_v15_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v15_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v16_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelOutputProfileAt _v1_F _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointKernelOutputProfileAt _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))
    _v10_shorterOutput))))))))) _v16_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false))))) (fun (_v17_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))))) _v17_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true)))) (fun (_v18_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_stageValue (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue _v18_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)) (fun (_v19_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true)))) _v19_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) (fun (_v20_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) _v20_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v21_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) _v21_changedOrdinal)) (@Eq.ndrec _v1_F (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput) true))
    (fun (_v22_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius) false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)
    true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v7_stageUnit)) _v22_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceVanishesFromFirstLaneToSecond _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (PSigma.fst _v7_stageUnit))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    _v7_stageUnit) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_stageValue (PSigma.fst _v7_stageUnit))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (fun (_v23_changedOrdinal : _v1_F) => (@Eq _v1_F _v23_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_stageValue (PSigma.fst _v7_stageUnit)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_stageValue (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F
    _v2_ring _v6_stageValue (PSigma.fst _v7_stageUnit) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v7_stageUnit) _v6_stageValue)
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_stageValue (PSigma.fst _v7_stageUnit)) (fun (_v24_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_stageValue (PSigma.fst _v7_stageUnit)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v24_changedOrdinal (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v7_stageUnit) _v6_stageValue) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring
    _v6_stageValue (PSigma.fst _v7_stageUnit)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true)) (midpointKernelScalingRetainsItsCoefficient _v1_F _v2_ring
    _v6_stageValue _v7_stageUnit (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) true) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) true))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput)) (midpointSourceAlignedBetweenInRangePositions _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v5_radius) (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v25_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (midpointMiddleInputIsShortPlusRadius _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_shorterOutput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_shorterOutput) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v5_radius) (fun
    (_v26_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v26_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor) _v5_radius)) (fun (_v27_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v5_radius) _v27_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor) _v5_radius) (fun
    (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius))))) true))

theorem midpointConvolutionOrdinalStaysInItsPhysicalOutput (_v1_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v3_firstOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_secondOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstInside : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor))) (_v6_secondInside :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_secondPredecessor))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstOrdinal _v4_secondOrdinal))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_secondPredecessor))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstOrdinal
    _v4_secondOrdinal) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v2_secondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v3_firstOrdinal _v1_firstPredecessor _v4_secondOrdinal
    _v2_secondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v3_firstOrdinal _v1_firstPredecessor
    _v5_firstInside) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v4_secondOrdinal _v2_secondPredecessor
    _v6_secondInside)))

theorem midpointLongOutputFirstPickReadsItsFullConvolution (_v1_F : Type) (_v2_ring :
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
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) :=
  (Or.elim (rdpc.MatrixMultiplicationExponent.FiniteData.natCompareLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (fun (_v10_outputFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))))) => (@Eq.ndrec _v1_F (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false)) (fun (_v11_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))) _v11_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))) (fun (_v12_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))) _v12_changedOrdinal)) (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v13_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v13_changedOrdinal (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (@Eq.ndrec Bool (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (fun (_v14_changedOrdinal : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v14_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.left (midpointBooleanCutReflectsItsBounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))))) _v10_outputFits)))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F
    _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    (midpointSourceAlignedBetweenInRangePositions _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex _v7_oldSecondOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    _v9_oldSecondOrdinalFits _v10_outputFits false))) (fun (_v15_outputOutside :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (fun (_v16_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))) _v16_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))) (fun (_v17_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))) _v17_changedOrdinal)) (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v18_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v18_changedOrdinal (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (@Eq.ndrec Bool (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (fun (_v19_changedOrdinal : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v19_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl false ((And.right (midpointBooleanCutReflectsItsBounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))))) _v15_outputOutside)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk _v7_oldSecondOrdinal false) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) false))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex))
    (fun (_v20_changedOrdinal : _v1_F) => (@Eq _v1_F _v20_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (midpointDeltaOnDifferentOrdinals _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) (fun (_v21_coefficientOutside :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    _v8_longerOutputIndex))) => (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal)
    (midpointConvolutionOrdinalStaysInItsPhysicalOutput _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v9_oldSecondOrdinalFits) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutputIndex)
    (fun (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) _v22_rewriteNatural)) _v15_outputOutside
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex))) _v7_oldSecondOrdinal) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal) (fun (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_firstIndex))) _v7_oldSecondOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutputIndex) _v21_coefficientOutside))))))))))

theorem midpointShiftKeepsStrictOrdinalBound (_v1_ordinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_shift : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inside :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_ordinal)
    _v2_bound)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_ordinal _v3_shift)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_bound _v3_shift)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_ordinal) _v3_shift) (fun (_v5_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_bound _v3_shift)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_ordinal)
    _v2_bound _v3_shift _v3_shift _v4_inside (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_shift))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_ordinal
    _v3_shift)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v1_ordinal _v3_shift))

theorem midpointPhysicalKernelToLongQuotientCancels (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) (_v8_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v9_shorterInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) (_v10_longerOutput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))
    (fun (_v11_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))) _v11_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))
    (fun (_v12_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))) _v12_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))) (fun (_v13_changedOrdinal : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))) _v13_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) (fun (_v14_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v14_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (fun (_v15_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) _v15_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (fun (_v16_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) _v16_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) (fun (_v17_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) _v17_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (fun (_v18_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v18_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v19_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) _v19_changedOrdinal)) (@Eq.ndrec _v1_F
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))) (fun (_v20_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) _v20_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceVanishesFromSecondLaneToFirst _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v10_longerOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (fun (_v21_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) _v21_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (fun (_v22_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) _v22_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt
    _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (fun (_v23_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) _v23_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt
    _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (fun (_v24_changedOrdinal : _v1_F) => (@Eq
    _v1_F _v24_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)))))) (fun
    (_v25_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v25_changedOrdinal
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (fun (_v26_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) _v26_changedOrdinal))) rfl (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v10_longerOutput)) (fun (_v27_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) _v27_changedOrdinal))
    (midpointLongOutputFirstPickReadsItsFullConvolution _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius)
    _v10_longerOutput (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (fun (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius))
    _v28_rewriteNatural)) (midpointShiftKeepsStrictOrdinalBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (midpointMiddleInputIsShortPlusRadius _v4_shorterSidePredecessor _v5_radius))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius)) (fun
    (_v29_changedOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v10_longerOutput)) (midpointOrdinalDelta _v1_F _v2_ring _v29_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius) (fun (_v30_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v30_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))) (fun (_v31_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    _v31_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) (fun (_v32_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))) _v32_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) (fun (_v33_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))) _v33_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v34_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))) _v34_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (fun (_v35_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) _v35_changedOrdinal)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v36_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) _v36_changedOrdinal)) (@Eq.ndrec _v1_F
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (fun (_v37_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) _v37_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceVanishesFromFirstLaneToSecond _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v5_radius)
    (midpointRemoveOrdinalPrefix _v5_radius (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v38_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) _v38_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (fun (_v39_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) _v39_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt
    _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (fun (_v40_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))) _v40_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt
    _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (fun (_v41_changedOrdinal : _v1_F) => (@Eq
    _v1_F _v41_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)))))) (fun
    (_v42_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v42_changedOrdinal
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius
    _v6_stageValue _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))) (fun (_v43_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v10_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (PSigma.fst (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v10_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) _v43_changedOrdinal))) rfl (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))
    (midpointLongOutputSecondPickReadsItsShiftedConvolution _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput) _v10_longerOutput
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v5_radius) (fun (_v44_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v44_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (midpointMiddleInputIsShortPlusRadius _v4_shorterSidePredecessor _v5_radius))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (fun (_v45_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v45_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue
    _v7_stageUnit (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointKernelInputProfileAt _v1_F _v2_ring _v5_radius _v6_stageValue _v7_stageUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v9_shorterInput))))) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_shorterInput)) _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v10_longerOutput)))))

def midpointLowQuotientInputProfileAt (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_ordinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PSigma (fun (_v5_firstValue : (PSigma (fun (_v4_firstValue
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v7_firstValue : (PSigma (fun (_v6_firstValue
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => Bool))) => (PSigma (fun (_v8_firstValue : _v1_F) => _v1_F)))))) :=
  (PSigma.mk (PSigma.mk _v3_ordinal false) (PSigma.mk (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))

theorem midpointPhysicalLowQuotientBlockIsLongConvolution (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v7_longerInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) (_v8_longerOutput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) (_v9_lowerSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)))) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutput))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (fun (_v10_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))))) _v10_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v11_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))))) _v11_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))) (fun (_v12_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))))
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput)))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.fst
    (PSigma.snd (midpointLowQuotientInputProfileAt _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput))))
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))))) _v12_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))) (fun (_v13_changedOrdinal :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))) _v13_changedOrdinal))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))) (fun (_v14_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v14_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) (fun (_v15_changedOrdinal : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) _v15_changedOrdinal))) rfl (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v16_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) _v16_changedOrdinal)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) (fun (_v17_changedOrdinal : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) _v17_changedOrdinal)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (fun (_v18_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v18_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))) rfl
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (fun (_v19_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))) _v19_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))) (fun (_v20_changedOrdinal :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) _v20_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (fun (_v21_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) _v21_changedOrdinal))) rfl (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v22_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) _v22_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))) (fun (_v23_changedOrdinal :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))) _v23_changedOrdinal))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) (fun (_v24_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v24_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))))) rfl
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) (fun (_v25_changedOrdinal :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) _v25_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero false) (PSigma.fst (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput))))))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (midpointSourceCoefficientBetweenProfiles _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v6_firstIndex (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v7_longerInput) false)
    (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v8_longerOutput))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) (fun (_v26_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) _v26_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v27_changedOrdinal : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))) _v27_changedOrdinal)) (@Eq.ndrec _v1_F
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (fun (_v28_changedOrdinal : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) _v28_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (midpointSourceVanishesFromFirstLaneToSecond _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) (midpointRemoveOrdinalPrefix _v5_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd
    (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointLongQuotientOutputProfileAt _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v8_longerOutput)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v6_firstIndex
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) false) (PSigma.fst (midpointLongQuotientOutputProfileAt _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v8_longerOutput))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v8_longerOutput)) (midpointLongOutputFirstPickReadsItsFullConvolution _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v7_longerInput) _v8_longerOutput _v9_lowerSide))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointBasis

end
