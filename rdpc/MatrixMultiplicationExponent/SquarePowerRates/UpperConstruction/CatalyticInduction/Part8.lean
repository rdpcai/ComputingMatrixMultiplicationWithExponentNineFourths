import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part7

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

theorem midpointGroupedSecondCoordinateCarriesItsExactBinarySector (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_binaryCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_groupedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v8_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) : (∀ (_v9_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v8_symbol))),
    ((MidpointBasis.midpointSectorLabelOfPackedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor)
    (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_groupedCoordinate _v8_symbol _v9_sectorRank)) = _v8_symbol)) :=
  (xmlSumElim% ((fun (_v10_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v8_symbol))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v12_sectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v11_replaceCoordinate))),
    ((MidpointBasis.midpointSectorLabelOfPackedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor)
    (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_groupedCoordinate _v11_replaceCoordinate _v12_sectorRank)) = _v11_replaceCoordinate))) (fun
    (_v13_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (MidpointBasis.midpointShortSectorJoinRecoversItsSymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor) (thePackedSecondCoordinateReadsBackItsExactWord
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_groupedCoordinate)) _v13_shortFactorRank))) _v8_symbol _v10_firstIndex))) ((fun (_v15_laterIndex : (PSigma (fun
    (_v14_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v14_tailOrdinal) = _v8_symbol)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v15_laterIndex)) (fun (_v16_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v17_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v16_replaceCoordinate))),
    ((MidpointBasis.midpointSectorLabelOfPackedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor)
    (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_groupedCoordinate _v16_replaceCoordinate _v17_sectorRank)) = _v16_replaceCoordinate))) (xmlSumElim% ((fun
    (_v18_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v15_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v20_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v19_replaceCoordinate)))), ((MidpointBasis.midpointSectorLabelOfPackedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor)
    (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_groupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v19_replaceCoordinate) _v20_sectorRank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v19_replaceCoordinate)))) (fun (_v21_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (MidpointBasis.midpointLongSectorJoinRecoversItsSymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor) (thePackedSecondCoordinateReadsBackItsExactWord
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_groupedCoordinate)) _v21_longFactorRank))) (PSigma.fst _v15_laterIndex) _v18_firstIndex))) ((fun (_v23_laterIndex :
    (PSigma (fun (_v22_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_tailOrdinal) = (PSigma.fst _v15_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v23_laterIndex)) (fun (_v24_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v25_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v24_replaceCoordinate)))), ((MidpointBasis.midpointSectorLabelOfPackedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor)
    (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_groupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v24_replaceCoordinate) _v25_sectorRank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v24_replaceCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v26_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v23_laterIndex)))))), ((MidpointBasis.midpointSectorLabelOfPackedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor)
    (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_groupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v23_laterIndex))) _v26_sectorRank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v23_laterIndex))))) (PSigma.fst _v23_laterIndex)) (PSigma.fst _v15_laterIndex) (PSigma.snd _v23_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v15_laterIndex)))) _v8_symbol (PSigma.snd _v15_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_symbol)))

theorem midpointSelectedWordKeepsTheExactSecondSectorLabel (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_binaryCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v8_selectedCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength))) (_v9_codePasses :
    (((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v6_wordLength _v7_binaryCounts) _v8_selectedCode) = true))
    (_v10_groupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v11_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) : ((MidpointBasis.midpointSectorLabelOfPackedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor)
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_selectedCode _v9_codePasses _v10_groupedCoordinate _v11_position)) =
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_selectedCode _v11_position)) :=
  (midpointGroupedSecondCoordinateCarriesItsExactBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v7_binaryCounts _v10_groupedCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_selectedCode _v11_position) ((PSigma.fst
    (PSigma.snd (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_binaryCounts
    _v8_selectedCode _v9_codePasses (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_selectedCode _v11_position))))) _v11_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_selectedCode _v11_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_selectedCode _v11_position) rfl)))

theorem midpointGroupedThirdCoordinateCarriesItsExactBinarySector (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_binaryCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_groupedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v8_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) : (∀ (_v9_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v8_symbol))),
    ((MidpointBasis.midpointSectorLabelOfPackedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterPredecessor)) (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v7_groupedCoordinate _v8_symbol _v9_sectorRank)) = _v8_symbol)) :=
  (xmlSumElim% ((fun (_v10_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v8_symbol))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v12_sectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v11_replaceCoordinate))),
    ((MidpointBasis.midpointSectorLabelOfPackedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterPredecessor)) (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v7_groupedCoordinate _v11_replaceCoordinate _v12_sectorRank)) =
    _v11_replaceCoordinate))) (fun (_v13_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (MidpointBasis.midpointShortSectorJoinRecoversItsSymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterPredecessor))
    (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_groupedCoordinate)) _v13_shortFactorRank))) _v8_symbol _v10_firstIndex))) ((fun (_v15_laterIndex : (PSigma (fun
    (_v14_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v14_tailOrdinal) = _v8_symbol)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v15_laterIndex)) (fun (_v16_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v17_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v16_replaceCoordinate))),
    ((MidpointBasis.midpointSectorLabelOfPackedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterPredecessor)) (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v7_groupedCoordinate _v16_replaceCoordinate _v17_sectorRank)) =
    _v16_replaceCoordinate))) (xmlSumElim% ((fun (_v18_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v15_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v20_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v19_replaceCoordinate)))), ((MidpointBasis.midpointSectorLabelOfPackedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterPredecessor))
    (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_groupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v19_replaceCoordinate) _v20_sectorRank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v19_replaceCoordinate)))) (fun (_v21_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (MidpointBasis.midpointLongSectorJoinRecoversItsSymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterPredecessor))
    (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_groupedCoordinate)) _v21_longFactorRank))) (PSigma.fst _v15_laterIndex) _v18_firstIndex))) ((fun (_v23_laterIndex :
    (PSigma (fun (_v22_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_tailOrdinal) = (PSigma.fst _v15_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v23_laterIndex)) (fun (_v24_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v25_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v24_replaceCoordinate)))), ((MidpointBasis.midpointSectorLabelOfPackedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterPredecessor))
    (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_groupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v24_replaceCoordinate) _v25_sectorRank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v24_replaceCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v26_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v23_laterIndex)))))), ((MidpointBasis.midpointSectorLabelOfPackedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterPredecessor))
    (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_groupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v23_laterIndex))) _v26_sectorRank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v23_laterIndex))))) (PSigma.fst _v23_laterIndex)) (PSigma.fst _v15_laterIndex) (PSigma.snd _v23_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v15_laterIndex)))) _v8_symbol (PSigma.snd _v15_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_symbol)))

theorem midpointSelectedWordKeepsTheExactThirdSectorLabel (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_binaryCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v8_selectedCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength))) (_v9_codePasses :
    (((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v6_wordLength _v7_binaryCounts) _v8_selectedCode) = true))
    (_v10_groupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v11_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) : ((MidpointBasis.midpointSectorLabelOfPackedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterPredecessor))
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_selectedCode _v9_codePasses _v10_groupedCoordinate _v11_position)) =
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_selectedCode _v11_position)) :=
  (midpointGroupedThirdCoordinateCarriesItsExactBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v7_binaryCounts _v10_groupedCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_selectedCode _v11_position) ((PSigma.fst
    (PSigma.snd (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_binaryCounts
    _v8_selectedCode _v9_codePasses (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_selectedCode _v11_position))))) _v11_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_selectedCode _v11_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_selectedCode _v11_position) rfl)))

opaque pullBackTheActualPolynomialStageAlongExactOutputCoordinates (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_source :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_stageOutput :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_newOutput :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_stage :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    _v3_source _v4_stageOutput _v6_degree)) (_v8_firstMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_stageOutput))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_newOutput))) (_v9_secondMap :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_stageOutput)) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_newOutput))) (_v10_thirdMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_stageOutput))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_newOutput))) (_v14_pointwiseConstant : ((∀ (_v11_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_newOutput))),
    ((∀ (_v12_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_newOutput))), ((∀ (_v13_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_newOutput))),
    (((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_newOutput) _v11_first _v12_second _v13_third) =
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_stageOutput) (_v8_firstMap _v11_first) (_v9_secondMap
    _v12_second) (_v10_thirdMap _v13_third)))) : Prop)) : Prop)) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    _v3_source _v5_newOutput _v6_degree) :=
  (PSigma.mk (fun (_v15_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_degree))) => (fun (_v16_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_newOutput))) =>
    (fun (_v17_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_newOutput))) => (fun (_v18_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_newOutput))) => ((PSigma.fst _v7_stage) _v15_degree (_v8_firstMap
    _v16_first) (_v9_secondMap _v17_second) (_v10_thirdMap _v18_third)))))) (PSigma.mk (fun (_v19_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_newOutput))) =>
    (fun (_v20_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_newOutput))) => (fun (_v21_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_newOutput))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_stageOutput (_v8_firstMap _v19_first) (_v9_secondMap
    _v20_second) (_v10_thirdMap _v21_third)) (fun (_v22_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v23_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_degree))) => (fun
    (_v24_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_newOutput))) => (fun (_v25_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_newOutput))) => (fun (_v26_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_newOutput))) =>
    ((PSigma.fst _v7_stage) _v23_degree (_v8_firstMap _v24_first) (_v9_secondMap _v25_second) (_v10_thirdMap _v26_third))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v6_degree) _v19_first _v20_second _v21_third)
    _v22_replaceCoordinate)) ((PSigma.fst (PSigma.snd _v7_stage)) (_v8_firstMap _v19_first) (_v9_secondMap _v20_second)
    (_v10_thirdMap _v21_third)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_newOutput _v19_first _v20_second
    _v21_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_newOutput _v19_first
    _v20_second _v21_third) (fun (_v27_replaceCoordinate : _v1_K) => (@Eq _v1_K _v27_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_newOutput _v19_first _v20_second _v21_third))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_stageOutput (_v8_firstMap _v19_first) (_v9_secondMap
    _v20_second) (_v10_thirdMap _v21_third)) (_v14_pointwiseConstant _v19_first _v20_second _v21_third)))))) (fun (_v28_parameter
    : _v1_K) => (fun (_v29_unit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v28_parameter)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring _v3_source (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue
    _v1_K _v2_ring _v4_stageOutput _v6_degree (PSigma.fst _v7_stage) _v28_parameter)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v5_newOutput _v6_degree (fun (_v30_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_degree))) => (fun (_v31_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_newOutput))) =>
    (fun (_v32_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_newOutput))) => (fun (_v33_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_newOutput))) => ((PSigma.fst _v7_stage) _v30_degree (_v8_firstMap
    _v31_first) (_v9_secondMap _v32_second) (_v10_thirdMap _v33_third)))))) _v28_parameter) ((PSigma.snd (PSigma.snd _v7_stage))
    _v28_parameter _v29_unit)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K
    _v2_ring _v4_stageOutput _v6_degree (PSigma.fst _v7_stage) _v28_parameter)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v5_newOutput _v6_degree (fun (_v34_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_degree))) => (fun (_v35_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_newOutput))) =>
    (fun (_v36_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_newOutput))) => (fun (_v37_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_newOutput))) => ((PSigma.fst _v7_stage) _v34_degree (_v8_firstMap
    _v35_first) (_v9_secondMap _v36_second) (_v10_thirdMap _v37_third)))))) _v28_parameter) _v8_firstMap _v9_secondMap
    _v10_thirdMap (fun (_v38_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_newOutput))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_newOutput))) =>
    (fun (_v40_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_newOutput))) => rfl)))))))))

theorem aZeroGroupedCoefficientRemainsZeroUnderTheActualDegreeMask (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((coefficientMask _v1_K _v2_ring _v3_first _v4_second (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) :=
  (xmlSumRec% ((fun (_v7_sectorDecision : (xmlCoproduct% ((_v3_first = _v4_second)) ((((_v3_first = _v4_second) → False) :
    Prop)))) => ((xmlSumElim% ((fun (_v8_sameDegree : (_v3_first = _v4_second)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v9_differentDegree : (((_v3_first =
    _v4_second) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (_v7_sectorDecision))
    = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_first _v4_second)) ((fun (_v5_insideSector : (_v3_first
    = _v4_second)) => rfl)) ((fun (_v6_outsideSector : (((_v3_first = _v4_second) → False) : Prop)) => rfl)))

theorem aNaturalSquareIsZeroOnlyAtZero (_v1_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_squareIsZero :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v1_index) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : (_v1_index = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v4_squareIsZero : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_trialBound _v3_trialBound) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (_v3_trialBound =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v5_squareIsZero :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl) (fun
    (_v6_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previousTrial : (∀ (_v7_squareIsZero
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_previousTrialBound _v6_previousTrialBound) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (_v6_previousTrialBound =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v9_squareIsZero :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound) _v6_previousTrialBound) _v6_previousTrialBound)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)) (fun (_v10_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound) _v6_previousTrialBound) _v6_previousTrialBound)) _v10_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)) (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound) _v6_previousTrialBound) _v6_previousTrialBound)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound) _v6_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound)) (fun (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)) _v12_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound) _v6_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound) _v6_previousTrialBound)
    _v6_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound) _v6_previousTrialBound) _v6_previousTrialBound)))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_squareIsZero)))))) _v1_index) _v2_squareIsZero)

def triplingGapSubtractsInTheOrderedNaturalRange (_v1_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_lower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v4_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (fun (_v5_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    _v5_upper) (fun (_v6_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previousTrial : (∀
    (_v7_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun
    (_v9_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v10_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v11_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previousTrial :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (_v8_previousTrial _v11_previousTrialBound))) _v9_upper)))) _v2_lower)
    _v1_upper)

theorem theGapAtTheSameNewtonIndexIsZero (_v1_position : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((triplingGapSubtractsInTheOrderedNaturalRange _v1_position _v1_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((triplingGapSubtractsInTheOrderedNaturalRange _v2_trialBound
    _v2_trialBound) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl (fun (_v3_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v4_previousTrial : ((triplingGapSubtractsInTheOrderedNaturalRange
    _v3_previousTrialBound _v3_previousTrialBound) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    _v4_previousTrial)) _v1_position)

theorem equalGroupLabelsGiveZeroSeparationGap (_v1_group : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_sameLabel : (_v1_group = _v2_first)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v1_group)) (fun (_v4_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) _v4_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_first (fun
    (_v5_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_rewriteNatural
    _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v5_rewriteNatural)))) rfl _v1_group (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_group (fun (_v6_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_rewriteNatural
    _v1_group)) rfl _v2_first _v3_sameLabel)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v1_group)) (fun
    (_v7_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v1_group)) _v7_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v1_group) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v1_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v1_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_rewriteNatural (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v1_group)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theGapAtTheSameNewtonIndexIsZero _v1_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v1_group) (fun (_v9_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v1_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theGapAtTheSameNewtonIndexIsZero _v1_group))))

def theTriplingNewtonMonomialIndicator (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_second :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_K :=
  (xmlSumElim% ((fun (_v5_leftCase : (_v3_first = _v4_second)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) ((fun (_v6_rightCase : (((_v3_first = _v4_second) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_first _v4_second)))

theorem theNewtonMonomialIndicatorIsOneAtAnEqualDegree (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_sameDegree : (_v3_first = _v4_second)) : ((theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v3_first _v4_second) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) :=
  (xmlSumRec% ((fun (_v8_sectorDecision : (xmlCoproduct% ((_v3_first = _v4_second)) ((((_v3_first = _v4_second) → False) :
    Prop)))) => ((xmlSumElim% ((fun (_v9_leftCase : (_v3_first = _v4_second)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((fun (_v10_rightCase : (((_v3_first = _v4_second) →
    False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (_v8_sectorDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_first _v4_second)) ((fun (_v6_insideSector : (_v3_first
    = _v4_second)) => rfl)) ((fun (_v7_outsideSector : (((_v3_first = _v4_second) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)) (_v7_outsideSector _v5_sameDegree)))))

theorem theNewtonMonomialIndicatorIsZeroAtADifferentDegree (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_differentDegree : (((_v3_first = _v4_second) → False) : Prop)) : ((theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v3_first _v4_second) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) :=
  (xmlSumRec% ((fun (_v8_sectorDecision : (xmlCoproduct% ((_v3_first = _v4_second)) ((((_v3_first = _v4_second) → False) :
    Prop)))) => ((xmlSumElim% ((fun (_v9_leftCase : (_v3_first = _v4_second)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((fun (_v10_rightCase : (((_v3_first = _v4_second) →
    False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (_v8_sectorDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_first _v4_second)) ((fun (_v6_insideSector : (_v3_first
    = _v4_second)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (_v5_differentDegree _v6_insideSector)))) ((fun
    (_v7_outsideSector : (((_v3_first = _v4_second) → False) : Prop)) => rfl)))

theorem thePhaseBalanceCancelsItsCommonNaturalSummand (_v1_shared : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_equalSums : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_shared _v2_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_shared _v3_second))) : (_v2_first = _v3_second) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v7_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v8_sumEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_trialBound _v6_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_trialBound _v7_second))), (_v6_first = _v7_second))))) (fun (_v9_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v11_sumEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_first) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_second))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_first) (fun (_v12_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_first
    _v12_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_first) (fun
    (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_first))) rfl _v9_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v9_first)) _v10_second (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_second) (fun (_v14_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_first)
    _v14_rewriteNatural)) _v11_sumEquality _v10_second (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v10_second))))))
    (fun (_v15_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v19_previousTrial : (∀ (_v16_first
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v17_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v18_sumEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v15_previousTrialBound _v16_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v15_previousTrialBound _v17_second))), (_v16_first = _v17_second))))) =>
    (fun (_v20_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v21_second :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v22_sumEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound) _v20_first) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound) _v21_second))) => (_v19_previousTrial
    _v20_first _v21_second (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v15_previousTrialBound _v20_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v15_previousTrialBound _v21_second) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound) _v20_first) (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v15_previousTrialBound _v20_first)) _v23_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound) _v20_first) (fun (_v24_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound) _v20_first))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v15_previousTrialBound _v20_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v15_previousTrialBound
    _v20_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v15_previousTrialBound _v21_second)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound) _v21_second) (fun (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound) _v20_first) _v25_rewriteNatural))
    _v22_sumEquality (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v15_previousTrialBound _v21_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v15_previousTrialBound
    _v21_second)))))))))) _v1_shared) _v2_first _v3_second _v4_equalSums)

theorem theSeparationMomentCancelsTheCommonGroupLabel (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_shared :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_second :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared _v4_first) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shared _v5_second)) = (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v4_first _v5_second)) :=
  (xmlSumElim% ((fun (_v6_leftCase : (_v4_first = _v5_second)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v7_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared _v5_second)) _v7_replaceCoordinate))
    (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared
    _v4_first) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared _v5_second) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_first (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared _v4_first)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared _v8_rewriteNatural))) rfl _v5_second _v6_leftCase))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v4_first _v5_second) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v4_first _v5_second) (fun (_v9_replaceCoordinate : _v1_K) => (@Eq _v1_K _v9_replaceCoordinate
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v4_first _v5_second))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring _v4_first _v5_second _v6_leftCase))))) ((fun (_v10_rightCase : (((_v4_first = _v5_second) → False) : Prop)) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v11_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared
    _v4_first) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared _v5_second)) _v11_replaceCoordinate))
    (theNewtonMonomialIndicatorIsZeroAtADifferentDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shared _v4_first) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared _v5_second) (fun (_v12_matchingSums :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shared _v4_first) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shared _v5_second))) => (_v10_rightCase (thePhaseBalanceCancelsItsCommonNaturalSummand _v3_shared _v4_first _v5_second
    _v12_matchingSums)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v4_first _v5_second) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v4_first _v5_second) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v13_replaceCoordinate (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v4_first _v5_second))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring _v4_first _v5_second _v10_rightCase))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    _v4_first _v5_second)))

def triplingSingleMonomialAtFiniteDegree (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_degreeBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_coefficient : _v1_K) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degreeBound)) :=
  (fun (_v6_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degreeBound))) => (coefficientMask _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degreeBound) _v6_coefficient) _v4_exponent _v5_coefficient))

def triplingNewtonDifferenceHasTwoExactFiniteMonomials (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)) :=
  (fun (_v4_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree
    _v1_K _v2_ring _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v4_degree) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring _v3_degree _v3_degree (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v4_degree)))

theorem eachPositiveNewtonFactorHasConstantCoefficientOne (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_factorPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (fun (_v4_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor))) _v4_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor)))) (fun (_v5_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor)))) _v5_replaceCoordinate)) (@Eq.ndrec _v1_K (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor))) (fun (_v6_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v6_replaceCoordinate
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumRec% ((fun
    (_v9_finiteDegreeDecision : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => ((xmlSumElim% ((fun (_v10_sameDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((fun (_v11_differentDegree :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) :
    Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (_v9_finiteDegreeDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v7_degreeMatches :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl))
    ((fun (_v8_degreeDiffers : (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)) (_v8_degreeDiffers rfl)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (@Eq.ndrec _v1_K (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor))) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v12_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (xmlSumRec% ((fun (_v17_finiteDegreeDecision :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)))
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor)) → False) : Prop)))) => ((xmlSumElim% ((fun (_v18_sameDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))) ((fun (_v19_differentDegree :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor)) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    (_v17_finiteDegreeDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor))) ((fun (_v13_degreeMatches :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_factorPredecessor))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) ((fun (_v14_impossible : (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero _v3_factorPredecessor (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor) _v14_impossible))) _v13_degreeMatches))))
    ((fun (_v16_degreeDiffers : (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_factorPredecessor)) → False) : Prop)) => rfl)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))

def triplingFinitePhaseConvolution (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_leftDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rightDegree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_outputDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_leftCoefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_leftDegree))) (_v7_rightCoefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_rightDegree))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_outputDegree)) :=
  (fun (_v8_outputDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_outputDegree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_leftDegree) (fun (_v9_leftDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_leftDegree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_rightDegree) (fun (_v10_rightDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_rightDegree))) => (coefficientMask _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_outputDegree) _v8_outputDegree) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_leftDegree)
    _v9_leftDegree) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_rightDegree) _v10_rightDegree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_leftCoefficients
    _v9_leftDegree) (_v7_rightCoefficients _v10_rightDegree))))))))

def triplingNewtonDenominatorDegree (_v1_factorCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v3_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v4_previousTrial :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previousTrial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previousTrialBound)))) _v1_factorCount)

def theTriplingNewtonDenominatorHasActualFiniteCoefficients (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_factorCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_factorCount))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v4_trialBound))))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (fun (_v5_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v6_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v5_previousTrialBound)))) => (triplingFinitePhaseConvolution _v1_K _v2_ring
    (triplingNewtonDenominatorDegree _v5_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previousTrialBound) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previousTrialBound)) _v6_previousTrial (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previousTrialBound))))) _v3_factorCount)

theorem theClearedTriplingDenominatorHasConstantCoefficientOne (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_factorCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    _v3_factorCount (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (triplingNewtonDenominatorDegree _v3_factorCount))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    _v4_trialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (triplingNewtonDenominatorDegree _v4_trialBound))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (xmlSumRec% ((fun (_v7_finiteDegreeDecision :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => ((xmlSumElim% ((fun (_v8_sameDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((fun (_v9_differentDegree :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) :
    Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (_v7_finiteDegreeDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v5_degreeMatches :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl))
    ((fun (_v6_degreeDiffers : (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)) (_v6_degreeDiffers rfl))))) (fun (_v10_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v11_previousTrial : ((theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v10_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (triplingNewtonDenominatorDegree _v10_previousTrialBound))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))) _v12_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (triplingNewtonDenominatorDegree _v10_previousTrialBound))) (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)))) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))) _v13_replaceCoordinate))
    (zeroCoefficientConvolutionSum _v1_K _v2_ring (triplingNewtonDenominatorDegree _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound) (fun (_v14_leftDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v10_previousTrialBound)))) => (fun (_v15_rightDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v10_previousTrialBound _v14_leftDegree) (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound) _v15_rightDegree)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)))) (fun (_v16_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (triplingNewtonDenominatorDegree _v10_previousTrialBound))) (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)))) _v16_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (triplingNewtonDenominatorDegree _v10_previousTrialBound))) (fun (_v17_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (triplingNewtonDenominatorDegree _v10_previousTrialBound))) (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v17_replaceCoordinate
    (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v11_previousTrial)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound))) (fun (_v18_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v18_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (eachPositiveNewtonFactorHasConstantCoefficientOne _v1_K
    _v2_ring _v10_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring))))) _v3_factorCount)

theorem theSeparationPhaseConstantReadsOnlyTheUnshiftedCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_lastCopy :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_maximumShift : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_shift : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_coefficient : _v1_K) : ((triplingFinitePhaseConvolution
    _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift _v5_shift _v6_coefficient)
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) = (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_shift _v6_coefficient)) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring _v4_maximumShift _v5_shift _v6_coefficient (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_maximumShift))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v7_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift _v5_shift _v6_coefficient)
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v7_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift _v5_shift _v6_coefficient (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_maximumShift))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (triplingNewtonDenominatorDegree _v3_lastCopy)))) (fun
    (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift
    _v5_shift _v6_coefficient) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v8_replaceCoordinate)) (zeroCoefficientConvolutionSum _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (fun (_v9_leftDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift)))
    => (fun (_v10_rightDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_lastCopy)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift _v5_shift _v6_coefficient _v9_leftDegree) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K
    _v2_ring _v3_lastCopy _v10_rightDegree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift _v5_shift _v6_coefficient
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_maximumShift))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun
    (_v11_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift _v5_shift _v6_coefficient
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_maximumShift))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (triplingNewtonDenominatorDegree _v3_lastCopy))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift _v5_shift _v6_coefficient (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_maximumShift))
    _v11_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (theClearedTriplingDenominatorHasConstantCoefficientOne _v1_K _v2_ring _v3_lastCopy))) (triplingSingleMonomialAtFiniteDegree
    _v1_K _v2_ring _v4_maximumShift _v5_shift _v6_coefficient (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v4_maximumShift)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift _v5_shift _v6_coefficient
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_maximumShift))))

theorem theTriplingGapIsZeroBelowItsLowerIndex (_v1_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_second :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_first
    _v2_second)) : ((triplingGapSubtractsInTheOrderedNaturalRange _v1_first _v2_second) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v5_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v6_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_upper _v4_trialBound)),
    ((triplingGapSubtractsInTheOrderedNaturalRange _v5_upper _v4_trialBound) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v7_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v8_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_upper
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v7_upper (fun (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((triplingGapSubtractsInTheOrderedNaturalRange _v7_upper rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    (triplingGapSubtractsInTheOrderedNaturalRange _v9_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq _v7_upper
    _v8_ordered)))) (fun (_v10_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_previousTrial
    : (∀ (_v11_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v12_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_upper _v10_previousTrialBound)),
    ((triplingGapSubtractsInTheOrderedNaturalRange _v11_upper _v10_previousTrialBound) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun (_v14_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v15_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v16_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v15_trialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))), ((triplingGapSubtractsInTheOrderedNaturalRange _v15_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v17_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound))) => rfl) (fun (_v18_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_previousTrial : (∀ (_v19_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound))),
    ((triplingGapSubtractsInTheOrderedNaturalRange _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v21_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound))) =>
    (_v13_previousTrial _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    _v18_previousTrialBound _v10_previousTrialBound _v21_ordered))))) _v14_upper)))) _v2_second) _v1_first _v3_ordered)

theorem theTriplingGapReconstructsItsUpperIndexExactly (_v1_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_lower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_lower
    _v1_upper)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lower (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_upper _v2_lower)) = _v1_upper) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v5_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v6_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_trialBound _v5_upper)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_trialBound (triplingGapSubtractsInTheOrderedNaturalRange _v5_upper
    _v4_trialBound)) = _v5_upper)))) (fun (_v7_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_upper)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v7_upper))) (fun (_v9_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previousTrial : (∀ (_v10_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v11_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v9_previousTrialBound _v10_upper)), ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_previousTrialBound
    (triplingGapSubtractsInTheOrderedNaturalRange _v10_upper _v9_previousTrialBound)) = _v10_upper)))) => (fun (_v13_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v14_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v15_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_trialBound)), ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) (triplingGapSubtractsInTheOrderedNaturalRange
    _v14_trialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) = _v14_trialBound))) (fun
    (_v16_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) (triplingGapSubtractsInTheOrderedNaturalRange rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v16_ordered)))) (fun (_v17_previousTrialBound
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v19_previousTrial : (∀ (_v18_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v17_previousTrialBound)), ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) (triplingGapSubtractsInTheOrderedNaturalRange
    _v17_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) =
    _v17_previousTrialBound))) => (fun (_v20_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_previousTrialBound (triplingGapSubtractsInTheOrderedNaturalRange
    _v17_previousTrialBound _v9_previousTrialBound))) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) (triplingGapSubtractsInTheOrderedNaturalRange _v17_previousTrialBound _v9_previousTrialBound))
    _v21_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v9_previousTrialBound
    (triplingGapSubtractsInTheOrderedNaturalRange _v17_previousTrialBound _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_previousTrialBound
    (triplingGapSubtractsInTheOrderedNaturalRange _v17_previousTrialBound _v9_previousTrialBound)) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v9_previousTrialBound (triplingGapSubtractsInTheOrderedNaturalRange _v17_previousTrialBound _v9_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_rewriteNatural))) rfl _v17_previousTrialBound (_v12_previousTrial
    _v17_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v9_previousTrialBound
    _v17_previousTrialBound _v20_ordered))))))) _v13_upper)))) _v2_lower) _v1_upper _v3_ordered)

theorem zeroSeparationGapReflectsTheExactGroupLabel (_v1_group : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_gapIsZero : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : (_v1_group = _v2_first) :=
  (xmlSumElim% ((fun (_v4_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_group) _v2_first)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_first (fun (_v5_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_rewriteNatural
    _v2_first)) rfl _v1_group (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_group (triplingGapSubtractsInTheOrderedNaturalRange _v2_first
    _v1_group)) (fun (_v6_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_first _v6_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_group
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)) (fun (_v7_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_group (triplingGapSubtractsInTheOrderedNaturalRange _v2_first
    _v1_group)))) rfl _v2_first (theTriplingGapReconstructsItsUpperIndexExactly _v2_first _v1_group
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_group (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_group) _v2_first (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v9_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v10_previousTrial))) _v1_group)
    _v4_leftCase))) _v1_group (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_group rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v11_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_group
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)) _v11_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (fun
    (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_group
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_group _v12_rewriteNatural))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (fun (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    _v13_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) (fun (_v14_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)))) rfl (triplingGapSubtractsInTheOrderedNaturalRange
    _v2_first _v1_group) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v15_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) _v15_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first) (fun
    (_v16_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first
    _v1_group) _v16_rewriteNatural))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (theTriplingGapIsZeroBelowItsLowerIndex _v1_group _v2_first (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    _v1_group (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_group) _v2_first
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v17_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v17_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v18_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v19_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound) _v19_previousTrial))) _v1_group)
    _v4_leftCase))) (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_gapIsZero)) _v1_group
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_group)))))) ((fun (_v20_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_first _v1_group)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_first
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_group
    _v21_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_first (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (fun (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_first (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)))) rfl _v1_group
    (theTriplingGapReconstructsItsUpperIndexExactly _v1_group _v2_first _v20_rightCase)) _v2_first (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_first
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_first (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) _v23_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first) (fun (_v24_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_first (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_first _v24_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first) _v25_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (fun (_v26_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)))) rfl (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) (fun
    (_v27_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) _v27_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v28_rewriteNatural (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theTriplingGapIsZeroBelowItsLowerIndex _v2_first _v1_group
    _v20_rightCase)) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_gapIsZero)) _v2_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v2_first))))) ((triplingNaturalCutIsAnExecutableDecision _v1_group
    _v2_first)))

theorem theActualSeparationConstantIsExactlyTheDirectSumCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_lastCopy :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_degreeBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_group : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_third : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_baseCoefficient : _v1_K) : ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degreeBound
    (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degreeBound
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degreeBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degreeBound
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v5_group _v6_first)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third))) :=
  (@Eq.ndrec _v1_K (coefficientMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) (fun (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degreeBound (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degreeBound (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degreeBound (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degreeBound
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v10_replaceCoordinate))
    (theSeparationPhaseConstantReadsOnlyTheUnshiftedCoefficient _v1_K _v2_ring _v3_lastCopy _v4_degreeBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_group _v6_first)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v7_second _v8_third)) (xmlSumElim% ((fun (_v11_leftCase : (_v5_group = _v6_first)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v9_baseCoefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (coefficientMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) _v12_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v7_second _v8_third)) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) _v13_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))) (fun (_v14_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (coefficientMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) _v14_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))) (fun (_v15_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (coefficientMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) _v15_replaceCoordinate)) (@Eq.ndrec _v1_K
    (coefficientMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) (fun (_v16_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (coefficientMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) _v16_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first))) (fun (_v17_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (coefficientMask
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v17_rewriteNatural (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_group _v8_third)))))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (fun (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v18_rewriteNatural _v18_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (equalGroupLabelsGiveZeroSeparationGap _v5_group _v6_first
    _v11_leftCase))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))) (xmlSumRec% ((fun (_v21_finiteDegreeDecision :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => ((xmlSumElim% ((fun (_v22_sameDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))))) ((fun (_v23_differentDegree :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) :
    Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (_v21_finiteDegreeDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v19_degreeMatches :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl))
    ((fun (_v20_degreeDiffers : (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_group _v8_third)))) (_v20_degreeDiffers rfl)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_group _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_first (fun (_v24_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_group _v8_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v24_rewriteNatural
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))))) rfl _v5_group (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_group (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v25_rewriteNatural
    _v5_group)) rfl _v6_first _v11_leftCase))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)) (fun (_v26_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v9_baseCoefficient _v26_replaceCoordinate))) rfl (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second
    _v8_third) (theSeparationMomentCancelsTheCommonGroupLabel _v1_K _v2_ring _v5_group _v7_second _v8_third)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v9_baseCoefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) (@Eq.ndrec _v1_K _v9_baseCoefficient (fun
    (_v27_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v27_replaceCoordinate (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v7_second _v8_third)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v9_baseCoefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v28_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v28_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))) rfl _v9_baseCoefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring _v9_baseCoefficient))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_group _v6_first))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v29_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v9_baseCoefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient _v29_replaceCoordinate)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)))) rfl (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v5_group _v6_first) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_group _v6_first) (fun
    (_v30_replaceCoordinate : _v1_K) => (@Eq _v1_K _v30_replaceCoordinate (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_group _v6_first))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K _v2_ring _v5_group _v6_first _v11_leftCase)))))) ((fun (_v31_rightCase :
    (((_v5_group = _v6_first) → False) : Prop)) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v32_replaceCoordinate : _v1_K) => (@Eq _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third)))) _v32_replaceCoordinate)) (xmlSumRec% ((fun
    (_v37_finiteDegreeDecision : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)))))
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v38_sameDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))))) ((fun (_v39_differentDegree :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)))) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    (_v37_finiteDegreeDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first))))) ((fun (_v33_degreeMatches :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first))))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_group _v8_third))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) ((fun (_v34_squareIsZero :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first))))) => (_v31_rightCase (zeroSeparationGapReflectsTheExactGroupLabel _v5_group _v6_first
    (aNaturalSquareIsZeroOnlyAtZero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (fun (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v35_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first))) _v34_squareIsZero))))) _v33_degreeMatches))))
    ((fun (_v36_degreeDiffers : (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_first _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group
    _v6_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v6_first
    _v5_group) (triplingGapSubtractsInTheOrderedNaturalRange _v5_group _v6_first)))) → False) : Prop)) => rfl)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_group _v6_first))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_group _v6_first))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) (fun (_v40_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v40_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v5_group _v6_first)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) (fun (_v41_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v5_group _v6_first)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third))
    _v41_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v7_second _v8_third)) (fun (_v42_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_group _v6_first))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) _v42_replaceCoordinate)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_group _v6_first) (fun (_v43_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v9_baseCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_group _v6_first))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient _v43_replaceCoordinate)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring _v5_group _v6_first _v31_rightCase)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v7_second _v8_third)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v9_baseCoefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v44_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v9_baseCoefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v7_second _v8_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v44_replaceCoordinate
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v8_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring _v9_baseCoefficient)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v7_second _v8_third))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v5_group _v6_first))))

theorem theActualChargedConstantIsTheDiagonalAndTheExactGroupedKernel (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_lastCopy :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_firstGroup : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_secondGroup :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_thirdGroup : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_secondEndpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_thirdEndpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_originalCoefficient : _v1_K) (_v11_groupedCoefficient : _v1_K)
    (_v13_differentGroupsVanish : (∀ (_v12_differentGroups : (((_v6_secondGroup = _v7_thirdGroup) → False) : Prop)),
    (_v10_originalCoefficient = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    (_v16_sameGroupsRetainKernel : (∀ (_v14_firstAndSecond : (_v5_firstGroup = _v6_secondGroup)), (∀ (_v15_firstAndThird :
    (_v5_firstGroup = _v7_thirdGroup)), (_v10_originalCoefficient = _v11_groupedCoefficient)))) : ((triplingFinitePhaseConvolution
    _v1_K _v2_ring _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient))) :=
  (xmlSumElim% ((fun (_v17_leftCase : (_v6_secondGroup = _v7_thirdGroup)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_originalCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) (fun (_v18_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v18_replaceCoordinate)) (@Eq.ndrec _v1_K (triplingFinitePhaseConvolution
    _v1_K _v2_ring _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_secondGroup _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) (fun (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v19_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_thirdGroup (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_rewriteNatural _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))))) rfl _v6_secondGroup (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_secondGroup (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v21_rewriteNatural
    _v6_secondGroup)) rfl _v7_thirdGroup _v17_leftCase)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup)) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) (theActualSeparationConstantIsExactlyTheDirectSumCoefficient _v1_K _v2_ring
    _v3_lastCopy _v4_degree _v6_secondGroup _v5_firstGroup _v8_secondEndpoint _v9_thirdEndpoint _v10_originalCoefficient))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (xmlSumElim% ((fun (_v22_leftCase : (_v5_firstGroup =
    _v6_secondGroup)) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient) (fun
    (_v23_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup)) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) _v23_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v11_groupedCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) (fun (_v24_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup)) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) _v24_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) (fun (_v25_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup)) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) _v25_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_originalCoefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) (fun (_v26_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup)) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) _v26_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v6_secondGroup _v5_firstGroup) (fun (_v27_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_originalCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_originalCoefficient _v27_replaceCoordinate) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K _v2_ring _v6_secondGroup _v5_firstGroup (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_firstGroup (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v28_rewriteNatural
    _v5_firstGroup)) rfl _v6_secondGroup _v22_leftCase))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v10_originalCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v29_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_originalCoefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v29_replaceCoordinate (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)))) rfl _v10_originalCoefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring _v10_originalCoefficient)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v11_groupedCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) (@Eq.ndrec _v1_K
    _v10_originalCoefficient (fun (_v30_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v30_replaceCoordinate (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)))) rfl _v11_groupedCoefficient (_v16_sameGroupsRetainKernel _v22_leftCase
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_secondGroup (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_firstGroup
    _v31_rewriteNatural)) _v22_leftCase _v7_thirdGroup _v17_leftCase)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)
    _v11_groupedCoefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring _v11_groupedCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (fun (_v32_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v32_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)
    _v11_groupedCoefficient) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)
    _v11_groupedCoefficient)) (fun (_v33_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) _v33_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup)) (fun
    (_v34_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v34_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v35_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    _v35_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v7_thirdGroup)) (fun (_v36_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    _v36_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (fun (_v37_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v5_firstGroup _v7_thirdGroup)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v37_replaceCoordinate (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring _v5_firstGroup _v6_secondGroup _v22_leftCase)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup) (fun
    (_v38_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v7_thirdGroup)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v38_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring _v5_firstGroup _v7_thirdGroup (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_secondGroup (fun
    (_v39_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_firstGroup _v39_rewriteNatural)) _v22_leftCase _v7_thirdGroup
    _v17_leftCase)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)
    _v11_groupedCoefficient))))))) ((fun (_v40_rightCase : (((_v5_firstGroup = _v6_secondGroup) → False) : Prop)) => (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v41_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v10_originalCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) _v41_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint)) (fun (_v42_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_originalCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) _v42_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v10_originalCoefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) (fun (_v43_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup)) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) _v43_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v6_secondGroup _v5_firstGroup) (fun (_v44_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_originalCoefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_secondGroup _v5_firstGroup))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_originalCoefficient _v44_replaceCoordinate) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (theNewtonMonomialIndicatorIsZeroAtADifferentDegree _v1_K _v2_ring _v6_secondGroup _v5_firstGroup (fun (_v45_sameLabel :
    (_v6_secondGroup = _v5_firstGroup)) => (_v40_rightCase (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v6_secondGroup (fun (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v46_rewriteNatural _v6_secondGroup)) rfl _v5_firstGroup _v45_sameLabel)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v47_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_originalCoefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v47_replaceCoordinate (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring _v10_originalCoefficient)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (fun (_v48_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v48_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)
    _v11_groupedCoefficient)) (fun (_v49_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) _v49_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup)) (fun
    (_v50_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v50_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup)) (fun
    (_v51_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v5_firstGroup _v7_thirdGroup)) _v51_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v5_firstGroup _v6_secondGroup) (fun (_v52_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v52_replaceCoordinate (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (theNewtonMonomialIndicatorIsZeroAtADifferentDegree _v1_K _v2_ring _v5_firstGroup _v6_secondGroup _v40_rightCase))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v7_thirdGroup)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)
    _v11_groupedCoefficient))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v5_firstGroup
    _v6_secondGroup)))))) ((fun (_v53_rightCase : (((_v6_secondGroup = _v7_thirdGroup) → False) : Prop)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v54_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v54_replaceCoordinate)) (@Eq.ndrec _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v55_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v55_replaceCoordinate)) (@Eq.ndrec _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstGroup _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint)))) (fun
    (_v56_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v56_replaceCoordinate)) (@Eq.ndrec _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint)))) (fun
    (_v57_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_degree
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v57_replaceCoordinate))
    (theSeparationPhaseConstantReadsOnlyTheUnshiftedCoefficient _v1_K _v2_ring _v3_lastCopy _v4_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint)))) (coefficientMask
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstGroup _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (@Eq.ndrec _v1_K _v10_originalCoefficient (fun (_v58_replaceCoordinate : _v1_K) => (@Eq _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_originalCoefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup
    _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint)))) (coefficientMask
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v58_replaceCoordinate (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup _v8_secondEndpoint)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v13_differentGroupsVanish _v53_rightCase)))
    (coefficientMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstGroup _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))) (fun
    (_v59_replaceCoordinate : _v1_K) => (@Eq _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstGroup _v8_secondEndpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint))))
    (coefficientMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange
    _v6_secondGroup _v5_firstGroup))) _v59_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstGroup _v8_secondEndpoint)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_thirdGroup _v9_thirdEndpoint)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (aZeroGroupedCoefficientRemainsZeroUnderTheActualDegreeMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_firstGroup
    _v6_secondGroup) (triplingGapSubtractsInTheOrderedNaturalRange _v6_secondGroup _v5_firstGroup)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (fun (_v60_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v60_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)
    _v11_groupedCoefficient)) (fun (_v61_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) _v61_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup)) (fun
    (_v62_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v62_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint) _v11_groupedCoefficient)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (xmlSumElim% ((fun (_v63_leftCase : (_v5_firstGroup =
    _v6_secondGroup)) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v64_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    _v64_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup)
    (fun (_v65_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v5_firstGroup _v7_thirdGroup)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup) _v65_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup (fun (_v66_wouldMatchBothGroups : (_v5_firstGroup = _v7_thirdGroup)) =>
    (_v53_rightCase (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_firstGroup (fun (_v67_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_secondGroup
    _v67_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_firstGroup (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v68_rewriteNatural
    _v5_firstGroup)) rfl _v6_secondGroup _v63_leftCase) _v7_thirdGroup _v66_wouldMatchBothGroups)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup))))) ((fun (_v69_rightCase : (((_v5_firstGroup = _v6_secondGroup) → False) : Prop)) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v7_thirdGroup)) (fun (_v70_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup))
    _v70_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup)
    (fun (_v71_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v6_secondGroup) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v5_firstGroup _v7_thirdGroup)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v71_replaceCoordinate (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_firstGroup _v7_thirdGroup)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring _v5_firstGroup _v6_secondGroup _v69_rightCase)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v5_firstGroup _v7_thirdGroup))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v5_firstGroup
    _v6_secondGroup)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v8_secondEndpoint _v9_thirdEndpoint)
    _v11_groupedCoefficient))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v6_secondGroup
    _v7_thirdGroup)))

theorem theCodedMidpointBinarySelectionHasThePublishedCount (_v1_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_counts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) : ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))) = (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_counts)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (fun (_v3_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) => (XMLPrimitives.ifThenElse
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts _v3_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v4_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))) _v4_rewriteNatural))
    (theSelectedTriplingCodesCountTheirActualPassingEntries (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_counts)
    (TriplingWordCounts.pointwiseCongruenceOfNaturalSums (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength) (fun (_v5_code :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) => (XMLPrimitives.ifThenElse
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts _v5_code)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v6_code : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_wordLength))) => (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v6_code)) (fun (_v7_code
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) => (xmlSumRec% ((fun (_v53_sectorDecision :
    (xmlCoproduct% (((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (((((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)))) => ((XMLPrimitives.ifThenElse (xmlSumElim% ((fun (_v54_leftCase :
    ((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => true))
    ((fun (_v55_rightCase : ((((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => false)) (_v53_sectorDecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (theMidpointBinaryWordMaskIsTheExactCountTestProduct
    _v1_wordLength _v2_counts _v7_code) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v8_insideSector :
    ((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength
    _v2_counts _v7_code) (fun (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_rewriteNatural (theMidpointBinaryWordMaskIsTheExactCountTestProduct
    _v1_wordLength _v2_counts _v7_code))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_insideSector))) ((fun (_v10_outsideSector :
    ((((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => (Or.elim (rdpc.MatrixMultiplicationExponent.FiniteData.natCompareLT
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength
    _v2_counts _v7_code)) (fun (_v11_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code))) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength
    _v2_counts _v7_code)) (_v10_outsideSector (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (theProductOfTernaryCountTestsIsAtMostOne (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v12_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v16_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v13_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v14_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v7_code _v13_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v15_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v13_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v13_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_symbol)))))) = (_v2_counts _v12_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v20_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v17_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v18_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v7_code _v17_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v19_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v17_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v17_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_symbol)))))) = (_v2_counts _v12_symbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_wordLength (fun (_v21_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v22_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v21_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_symbol)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v23_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v21_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v21_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_symbol)))))) (_v2_counts _v12_symbol))))) (fun (_v24_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumRec% ((fun (_v42_sectorDecision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v36_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v37_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v7_code _v36_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v38_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v36_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v36_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v24_symbol)))))) = (_v2_counts _v24_symbol))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun
    (_v39_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v40_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v7_code _v39_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v41_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v39_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v39_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v24_symbol)))))) = (_v2_counts _v24_symbol)) → False) : Prop)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (xmlSumElim% ((fun (_v46_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v43_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v44_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v7_code _v43_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v45_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v43_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v43_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v24_symbol)))))) = (_v2_counts _v24_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v50_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v47_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v48_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v7_code _v47_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v49_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v47_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v47_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v24_symbol)))))) = (_v2_counts _v24_symbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v42_sectorDecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v33_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v34_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v7_code _v33_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v35_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v33_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v33_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v24_symbol)))))) (_v2_counts _v24_symbol))) ((fun (_v28_insideSector : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_wordLength (fun (_v25_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v26_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v25_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v27_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v25_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v25_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v24_symbol)))))) = (_v2_counts _v24_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v32_outsideSector : ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v29_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v30_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v7_code _v29_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v31_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v29_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v7_code _v29_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v24_symbol)))))) = (_v2_counts _v24_symbol)) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_positive)))) (fun (_v51_zeroBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code) (fun (_v52_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v52_rewriteNatural
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v7_code) _v51_zeroBound))))))))))

def theExactMidpointBinaryCountSuppliesTheSelectedCodeInjection (_v1_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_counts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) : (PSigma
    (fun (_v3_selectedCodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)) (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_counts))) => (PSigma (fun (_v5_firstCoordinate : (∀
    (_v4_keptRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_counts))),
    ((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts (_v3_selectedCodes _v4_keptRank)) =
    true))) => (∀ (_v6_firstRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_counts))), (∀ (_v7_secondRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_counts))), (∀ (_v8_sameCode : ((_v3_selectedCodes _v6_firstRank) = (_v3_selectedCodes _v7_secondRank))), (_v6_firstRank =
    _v7_secondRank)))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))) (fun (_v9_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_selectedCodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_wordLength)) _v9_rewriteNatural)) => (PSigma (fun (_v12_firstCoordinate : (∀ (_v11_keptRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rewriteNatural)),
    ((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts (_v10_selectedCodes _v11_keptRank)) =
    true))) => (∀ (_v13_firstRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rewriteNatural)), (∀ (_v14_secondRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rewriteNatural)), (∀ (_v15_sameCode : ((_v10_selectedCodes
    _v13_firstRank) = (_v10_selectedCodes _v14_secondRank))), (_v13_firstRank = _v14_secondRank))))))))) ((fun (_v22_typedProof :
    (PSigma (fun (_v16_selectedCodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))) => (PSigma (fun (_v18_firstCoordinate
    : (∀ (_v17_keptRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))),
    ((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts (_v16_selectedCodes _v17_keptRank)) =
    true))) => (∀ (_v19_firstRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))), (∀ (_v20_secondRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))), (∀ (_v21_sameCode :
    ((_v16_selectedCodes _v19_firstRank) = (_v16_selectedCodes _v20_secondRank))), (_v19_firstRank = _v20_secondRank))))))))) =>
    _v22_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))) (fun (_v23_firstRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))) => (fun (_v24_secondRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))) => (fun (_v25_sameCode :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank)) (fun
    (_v26_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)))) _v23_firstRank
    _v26_replaceCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank)) (fun
    (_v27_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)))) _v27_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank)))) rfl _v23_firstRank
    ((@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank) (fun
    (_v28_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) => ((∀ (_v29_passingFlag :
    ((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts _v28_replaceCoordinate) = true)),
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank)) = _v23_firstRank) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v28_replaceCoordinate _v29_passingFlag)
    = _v23_firstRank)) : Prop)) : Prop)) (fun (_v30_passingFlag : ((theMidpointBinaryWordSelectionUsesItsExecutableCountTest
    _v1_wordLength _v2_counts (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank)) = true)) => (fun
    (_v31_firstRank : ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank)) = _v23_firstRank)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank_at (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank _v30_passingFlag)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank) _v25_sameCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank_at (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v23_firstRank)))) _v24_secondRank
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank_at (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength)
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts)) _v24_secondRank)))))))))
    (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_counts)
    (theCodedMidpointBinarySelectionHasThePublishedCount _v1_wordLength _v2_counts))

def theActualMidpointCodeSelectionAtThePublishedCount (_v1_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_counts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v3_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_exactCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_counts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordCountPredecessor))) : (PSigma (fun (_v5_selectedCodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_wordLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordCountPredecessor))) => (PSigma (fun
    (_v7_firstCoordinate : (∀ (_v6_keptRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordCountPredecessor))),
    ((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts (_v5_selectedCodes _v6_keptRank)) =
    true))) => (∀ (_v8_firstRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordCountPredecessor))), (∀ (_v9_secondRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordCountPredecessor))), (∀ (_v10_sameCode : ((_v5_selectedCodes _v8_firstRank) = (_v5_selectedCodes _v9_secondRank))),
    (_v8_firstRank = _v9_secondRank)))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_counts) (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v12_selectedCodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_wordLength)) _v11_rewriteNatural)) => (PSigma (fun (_v14_firstCoordinate : (∀ (_v13_keptRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_rewriteNatural)),
    ((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts (_v12_selectedCodes _v13_keptRank)) =
    true))) => (∀ (_v15_firstRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_rewriteNatural)), (∀ (_v16_secondRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_rewriteNatural)), (∀ (_v17_sameCode : ((_v12_selectedCodes
    _v15_firstRank) = (_v12_selectedCodes _v16_secondRank))), (_v15_firstRank = _v16_secondRank)))))))))
    (theExactMidpointBinaryCountSuppliesTheSelectedCodeInjection _v1_wordLength _v2_counts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordCountPredecessor) _v4_exactCount)

theorem theActualTriplingPhaseGapFitsItsFiniteLabelRange (_v1_group : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_first
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_maximumLabel : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_groupBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_group _v3_maximumLabel)) (_v5_firstBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_first _v3_maximumLabel)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) _v3_maximumLabel) :=
  (xmlSumElim% ((fun (_v6_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_group) _v2_first)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (fun
    (_v7_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v7_rewriteNatural _v3_maximumLabel)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) _v2_first _v3_maximumLabel (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_group
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) _v8_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)) (fun
    (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v9_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_group (triplingGapSubtractsInTheOrderedNaturalRange
    _v2_first _v1_group)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_group (triplingGapSubtractsInTheOrderedNaturalRange _v2_first
    _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v1_group) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group))) (triplingGapSubtractsInTheOrderedNaturalRange _v2_first
    _v1_group) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first
    _v1_group))) _v2_first (theTriplingGapReconstructsItsUpperIndexExactly _v2_first _v1_group
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_group (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_group) _v2_first (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v11_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound) _v12_previousTrial))) _v1_group)
    _v6_leftCase))) _v5_firstBound) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (fun (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)))) rfl (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v14_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) _v14_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first) (fun (_v15_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) _v15_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theTriplingGapIsZeroBelowItsLowerIndex _v1_group _v2_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_group (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_group) _v2_first (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v16_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v16_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v17_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v18_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v17_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v17_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v18_previousTrial))) _v1_group)
    _v6_leftCase))) (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (triplingGapSubtractsInTheOrderedNaturalRange _v2_first
    _v1_group))))))) ((fun (_v19_rightCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_first _v1_group)) =>
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)
    (fun (_v20_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v20_rewriteNatural _v3_maximumLabel))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)
    _v1_group _v3_maximumLabel (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_first (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (fun (_v21_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)
    _v21_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v22_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_first (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v2_first (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_group _v2_first) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)))
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first))) _v1_group (theTriplingGapReconstructsItsUpperIndexExactly
    _v1_group _v2_first _v19_rightCase)) _v4_groupBound) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) (fun (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)))) rfl (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) (fun
    (_v24_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first)) _v24_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group) (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_first _v1_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v25_rewriteNatural (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theTriplingGapIsZeroBelowItsLowerIndex _v2_first _v1_group
    _v19_rightCase)) (triplingGapSubtractsInTheOrderedNaturalRange _v1_group _v2_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (triplingGapSubtractsInTheOrderedNaturalRange _v1_group
    _v2_first))))))) ((triplingNaturalCutIsAnExecutableDecision _v1_group _v2_first)))

def theChargedMidpointBinaryWordLayoutTensor (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_counts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v8_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_exactCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v7_counts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))) :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) :=
  ((fun (_v10_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v10_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (fun (_v11_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v12_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v13_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (packedCopies _v1_K _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius) _v6_wordLength) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K
    _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength ((fun (_v14_layoutCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v15_wordPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_counts ((PSigma.fst (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts
    _v8_wordCountPredecessor _v9_exactCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v14_layoutCoordinate))) ((PSigma.fst (PSigma.snd
    (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts _v8_wordCountPredecessor _v9_exactCount)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v14_layoutCoordinate))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v14_layoutCoordinate)))) _v15_wordPosition))) _v11_first)
    ((fun (_v16_layoutCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v17_wordPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_counts ((PSigma.fst (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts
    _v8_wordCountPredecessor _v9_exactCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v16_layoutCoordinate))) ((PSigma.fst (PSigma.snd
    (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts _v8_wordCountPredecessor _v9_exactCount)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v16_layoutCoordinate))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v16_layoutCoordinate)))) _v17_wordPosition))) _v12_second)
    ((fun (_v18_layoutCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v19_wordPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_counts ((PSigma.fst (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts
    _v8_wordCountPredecessor _v9_exactCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v18_layoutCoordinate))) ((PSigma.fst (PSigma.snd
    (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts _v8_wordCountPredecessor _v9_exactCount)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v18_layoutCoordinate))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v18_layoutCoordinate)))) _v19_wordPosition))) _v13_third)))
    (PSigma.fst (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength ((fun (_v20_layoutCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v21_wordPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_counts ((PSigma.fst (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts
    _v8_wordCountPredecessor _v9_exactCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v20_layoutCoordinate))) ((PSigma.fst (PSigma.snd
    (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts _v8_wordCountPredecessor _v9_exactCount)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v20_layoutCoordinate))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v20_layoutCoordinate)))) _v21_wordPosition))) _v11_first)
    ((fun (_v22_layoutCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v23_wordPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_counts ((PSigma.fst (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts
    _v8_wordCountPredecessor _v9_exactCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v22_layoutCoordinate))) ((PSigma.fst (PSigma.snd
    (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts _v8_wordCountPredecessor _v9_exactCount)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v22_layoutCoordinate))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v22_layoutCoordinate)))) _v23_wordPosition))) _v12_second)
    ((fun (_v24_layoutCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v25_wordPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_counts ((PSigma.fst (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts
    _v8_wordCountPredecessor _v9_exactCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v24_layoutCoordinate))) ((PSigma.fst (PSigma.snd
    (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts _v8_wordCountPredecessor _v9_exactCount)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v24_layoutCoordinate))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v24_layoutCoordinate)))) _v25_wordPosition))) _v13_third))))
    (PSigma.snd (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength ((fun (_v26_layoutCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v27_wordPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_counts ((PSigma.fst (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts
    _v8_wordCountPredecessor _v9_exactCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v26_layoutCoordinate))) ((PSigma.fst (PSigma.snd
    (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts _v8_wordCountPredecessor _v9_exactCount)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v26_layoutCoordinate))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v26_layoutCoordinate)))) _v27_wordPosition))) _v11_first)
    ((fun (_v28_layoutCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v29_wordPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_counts ((PSigma.fst (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts
    _v8_wordCountPredecessor _v9_exactCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v28_layoutCoordinate))) ((PSigma.fst (PSigma.snd
    (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts _v8_wordCountPredecessor _v9_exactCount)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v28_layoutCoordinate))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v28_layoutCoordinate)))) _v29_wordPosition))) _v12_second)
    ((fun (_v30_layoutCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) => (fun (_v31_wordPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_counts ((PSigma.fst (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts
    _v8_wordCountPredecessor _v9_exactCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v30_layoutCoordinate))) ((PSigma.fst (PSigma.snd
    (theActualMidpointCodeSelectionAtThePublishedCount _v6_wordLength _v7_counts _v8_wordCountPredecessor _v9_exactCount)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v30_layoutCoordinate))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_counts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v30_layoutCoordinate)))) _v31_wordPosition)))
    _v13_third))))))))))))

def newtonUnitLowerTriangularInverse (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_matrix :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v3_size)
    _v3_size)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    _v3_size) _v3_size) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_matrix : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v5_trialBound) _v5_trialBound)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v5_trialBound)
    _v5_trialBound))) (fun (_v7_matrix : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_row)))
    (fun (_v9_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previousTrial : (∀ (_v10_matrix
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    _v9_previousTrialBound) _v9_previousTrialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v9_previousTrialBound) _v9_previousTrialBound))) => (fun
    (_v12_matrix : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) => (fun (_v13_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound))) => (xmlSumElim% ((fun (_v14_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound) = _v13_row)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound) (fun (_v15_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) (fun (_v16_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound) _v16_column)) _v13_row _v14_firstIndex)))
    ((fun (_v18_laterIndex : (PSigma (fun (_v17_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v9_previousTrialBound)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v17_tailOrdinal)
    = _v13_row)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound (PSigma.fst _v18_laterIndex)) (fun
    (_v19_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound))) (fun (_v20_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) => (xmlSumElim% ((fun (_v21_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound) = _v20_column)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound) (fun
    (_v22_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v9_previousTrialBound (fun (_v23_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v11_previousTrial (fun (_v24_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (fun (_v25_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v12_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v24_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v25_tailColumn)))) (PSigma.fst
    _v18_laterIndex) _v23_column) ((fun (_v26_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound))
    => (_v12_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v26_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound))) _v23_column))))) _v20_column
    _v21_firstIndex))) ((fun (_v28_laterIndex : (PSigma (fun (_v27_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v9_previousTrialBound)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v27_tailOrdinal)
    = _v20_column)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound (PSigma.fst _v28_laterIndex)) (fun
    (_v29_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) => _v1_K) (_v11_previousTrial (fun
    (_v30_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (fun (_v31_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v12_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v30_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v31_tailColumn)))) (PSigma.fst
    _v18_laterIndex) (PSigma.fst _v28_laterIndex)) _v20_column (PSigma.snd _v28_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v9_previousTrialBound _v20_column)))) _v13_row (PSigma.snd
    _v18_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v9_previousTrialBound _v13_row)))))))
    _v3_size) _v4_matrix)

theorem mul_middle_exchange (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_a :
    _v1_K) (_v4_b : _v1_K) (_v5_c : _v1_K) (_v6_d : _v1_K) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a _v4_b)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v6_d)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_a _v5_c) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v6_d))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v4_b _v6_d))) (fun (_v7_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a _v4_b)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v6_d)) _v7_endpoint)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v4_b) _v6_d)) (fun (_v8_endpoint :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a _v4_b)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v6_d)) _v8_endpoint)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v5_c) _v6_d)) (fun (_v9_endpoint :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a _v4_b)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v6_d)) _v9_endpoint)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v4_b (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v6_d))) (fun (_v10_endpoint :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a _v4_b)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v6_d)) _v10_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v3_a _v4_b
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v6_d))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v5_c) _v6_d)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v5_c _v6_d)) (fun (_v11_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v6_d)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a _v11_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_b _v5_c) _v6_d) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v5_c) _v6_d) (fun (_v12_endpoint : _v1_K) => (@Eq
    _v1_K _v12_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v5_c) _v6_d))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v5_c _v6_d)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v4_b _v5_c _v6_d))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v4_b) _v6_d)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v5_c) (fun (_v13_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v5_c) _v6_d))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v13_endpoint _v6_d)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v4_b)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring _v4_b _v5_c)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v5_c (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v6_d))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v5_c _v4_b) _v6_d) (fun (_v14_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c _v4_b) _v6_d))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a _v14_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_c (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v4_b _v6_d)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v5_c _v4_b _v6_d)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_a _v5_c) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v6_d)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_a _v5_c) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v6_d)) (fun (_v15_endpoint :
    _v1_K) => (@Eq _v1_K _v15_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a _v5_c)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v6_d)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_a (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v5_c (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v6_d)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v3_a _v5_c
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_b _v6_d))))

theorem diagonal_contraction (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_K _v3_size)) (_v5_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v3_size)) (_v6_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v3_size)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v3_size (fun (_v7_i : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v8_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_size (fun (_v9_k : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v7_i) (_v5_second _v8_j)) (_v6_third
    _v9_k)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_size) _v7_i _v8_j _v9_k)))))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v10_i :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v10_i) (_v5_second _v10_i))
    (_v6_third _v10_i))))) :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v3_size (fun (_v11_i :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_size (fun (_v12_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v13_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v11_i) (_v5_second _v12_j)) (_v6_third
    _v13_k)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_size) _v11_i _v12_j _v13_k))))))) (fun
    (_v14_i : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v14_i) (_v5_second _v14_i))
    (_v6_third _v14_i))) (fun (_v15_i : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v16_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v16_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v16_j)) (_v6_third _v15_i)))) (fun
    (_v17_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun
    (_v18_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v3_size (fun (_v19_k : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v18_j))
    (_v6_third _v19_k)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_size) _v15_i _v18_j
    _v19_k)))))) _v17_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v3_size (fun (_v20_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_size (fun (_v21_k : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v20_j))
    (_v6_third _v21_k)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_size) _v15_i _v20_j
    _v21_k))))) (fun (_v22_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v22_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v22_j)) (_v6_third _v15_i))) (fun
    (_v23_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v24_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_third _v24_k)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v24_k))))) (fun (_v25_endpoint :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v26_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j)) (_v6_third
    _v26_k)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_size) _v15_i _v23_j _v26_k))))
    _v25_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v3_size (fun (_v27_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j)) (_v6_third
    _v27_k)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_size) _v15_i _v23_j _v27_k))) (fun
    (_v28_k : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_third _v28_k)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v28_k)))) (fun (_v29_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (_v6_third _v29_k)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v29_k))) (fun (_v30_endpoint : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v23_j)) (_v6_third _v29_k))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_size) _v15_i _v23_j _v29_k)) _v30_endpoint))
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_size) _v15_i _v23_j _v29_k)
    (fun (_v31_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v23_j)) (_v6_third _v29_k))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_size) _v15_i _v23_j _v29_k))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (_v6_third _v29_k)) _v31_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v29_k))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_K _v2_ring
    _v3_size _v15_i _v23_j _v29_k)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v23_j)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    _v3_size _v15_i _v23_j)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_third _v29_k)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v29_k))) (mul_middle_exchange _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (_v6_third _v29_k) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v29_k)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j)) (_v6_third _v15_i)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v32_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_third _v32_k) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v32_k)))))
    (fun (_v33_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun
    (_v34_k : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_third _v34_k)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v34_k))))) _v33_endpoint)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v35_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_third _v35_k) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v35_k)))))
    (fun (_v36_endpoint : _v1_K) => (@Eq _v1_K _v36_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v23_j)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    _v3_size _v15_i _v23_j)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v37_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_third _v37_k) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i
    _v37_k))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v38_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_third _v38_k)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v38_k)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_K _v2_ring _v3_size
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v23_j)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    _v3_size _v15_i _v23_j)) (fun (_v39_k : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_third _v39_k)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v39_k)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j)) (_v6_third _v15_i)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v40_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_third _v40_k) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v40_k))))
    (fun (_v41_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v23_j)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    _v3_size _v15_i _v23_j)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v42_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_third _v42_k) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v42_k)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v23_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v23_j)) _v41_endpoint))) rfl
    (_v6_third _v15_i) (@Eq.ndrec _v1_K (_v6_third _v15_i) (fun (_v43_endpoint : _v1_K) => (@Eq _v1_K _v43_endpoint (_v6_third
    _v15_i))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v44_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_third _v44_k) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v44_k))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_diagonal_factor _v1_K _v2_ring _v3_size _v15_i _v6_third)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v15_i)) (_v6_third _v15_i)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_size (fun (_v45_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v45_j)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    _v3_size _v15_i _v45_j)))) (_v6_third _v15_i)) (fun (_v46_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v47_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v47_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v47_j)) (_v6_third _v15_i))))
    _v46_endpoint)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v48_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v48_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v48_j)))) (_v6_third _v15_i)) (fun
    (_v49_endpoint : _v1_K) => (@Eq _v1_K _v49_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v50_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v50_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v50_j)))) (_v6_third _v15_i)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v51_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v51_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v51_j)) (_v6_third _v15_i))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_K _v2_ring _v3_size (fun (_v52_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v52_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v52_j))) (_v6_third _v15_i)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v15_i)) (_v6_third _v15_i)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v53_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v53_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v53_j)))) (fun (_v54_endpoint : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v55_j :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v55_j))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v15_i _v55_j)))) (_v6_third _v15_i))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v54_endpoint (_v6_third _v15_i)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v15_i)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v15_i)) (fun
    (_v56_endpoint : _v1_K) => (@Eq _v1_K _v56_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (_v4_first _v15_i) (_v5_second _v15_i)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size
    (fun (_v57_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_first _v15_i) (_v5_second _v57_j)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    _v3_size _v15_i _v57_j)))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_diagonal_factor _v1_K _v2_ring _v3_size
    _v15_i (fun (_v58_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v4_first _v15_i) (_v5_second _v58_j))))))))))

opaque theActualDiagonalCopiesContractWithTargetSpecificWeights (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_copyCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_source : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (_v5_baseTarget : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_baseRestriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring _v4_source
    _v5_baseTarget)) (_v7_firstWeights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v3_copyCount) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_baseTarget))) (_v8_secondWeights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v3_copyCount) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_baseTarget))) (_v9_thirdWeights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v3_copyCount) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_baseTarget))) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source) ((fun (_v10_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v10_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_baseTarget) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_baseTarget) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_baseTarget) (fun (_v11_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_baseTarget)))
    => (fun (_v12_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_baseTarget))) => (fun (_v13_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_baseTarget))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_copyCount (fun (_v14_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v7_firstWeights _v11_row _v14_copy) (_v8_secondWeights _v12_column _v14_copy)) (_v9_thirdWeights _v13_depth
    _v14_copy)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_baseTarget _v11_row _v12_column
    _v13_depth)))))))))) :=
  (PSigma.mk (fun (_v15_target : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_baseTarget))) => (fun (_v16_copyAndCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_firstWeights
    _v15_target (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_copyCount
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_source))) _v16_copyAndCoordinate))) ((PSigma.fst
    _v6_baseRestriction) _v15_target (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_copyCount (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_source))) _v16_copyAndCoordinate)))))) (PSigma.mk
    (fun (_v17_target : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_baseTarget))) => (fun (_v18_copyAndCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_secondWeights
    _v17_target (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_copyCount
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_source))) _v18_copyAndCoordinate))) ((PSigma.fst (PSigma.snd
    _v6_baseRestriction)) _v17_target (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_copyCount (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_source))) _v18_copyAndCoordinate)))))) (PSigma.mk
    (fun (_v19_target : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_baseTarget))) => (fun (_v20_copyAndCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v9_thirdWeights
    _v19_target (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_copyCount
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_source))) _v20_copyAndCoordinate))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v6_baseRestriction))) _v19_target (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_copyCount (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_source))) _v20_copyAndCoordinate)))))) (fun (_v21_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_baseTarget))) => (fun (_v22_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_baseTarget)))
    => (fun (_v23_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_baseTarget))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v24_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v25_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v26_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v27_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_copyCount (fun (_v28_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v7_firstWeights _v21_row _v28_copy) (_v8_secondWeights _v22_column _v28_copy)) (_v9_thirdWeights _v23_depth
    _v28_copy))))))))))) ((fun (_v29_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v29_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v30_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v31_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v32_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_baseTarget _v21_row _v22_column _v23_depth))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v33_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_copyCount (fun (_v34_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v7_firstWeights _v21_row _v34_copy) (_v8_secondWeights _v22_column _v34_copy)) (_v9_thirdWeights _v23_depth
    _v34_copy)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_baseTarget _v21_row _v22_column _v23_depth))
    _v33_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v35_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v36_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v37_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v38_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_copyCount (fun (_v39_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v7_firstWeights _v21_row _v39_copy) (_v8_secondWeights _v22_column _v39_copy)) (_v9_thirdWeights _v23_depth
    _v39_copy))))))))))) ((fun (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v40_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v41_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v42_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v43_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_baseTarget _v21_row _v22_column _v23_depth))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v44_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v44_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v45_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v45_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v46_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v47_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v48_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_copyCount (fun (_v49_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v7_firstWeights _v21_row _v49_copy) (_v8_secondWeights _v22_column _v49_copy)) (_v9_thirdWeights _v23_depth
    _v49_copy))))))))))) ((fun (_v50_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v50_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v51_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v52_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v53_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_baseTarget _v21_row _v22_column _v23_depth))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_copyCount (fun (_v54_copy :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_firstWeights _v21_row _v54_copy)
    (_v8_secondWeights _v22_column _v54_copy)) (_v9_thirdWeights _v23_depth _v54_copy))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_baseTarget _v21_row _v22_column _v23_depth))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductCoefficient _v1_K
    _v2_ring ((fun (_v55_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v55_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v56_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v57_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v58_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_copyCount (fun (_v59_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v7_firstWeights _v21_row _v59_copy) (_v8_secondWeights _v22_column _v59_copy)) (_v9_thirdWeights _v23_depth
    _v59_copy))))))))))) ((fun (_v60_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v60_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v61_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v62_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v63_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_baseTarget _v21_row _v22_column _v23_depth)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)) (fun (_v64_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)) (fun (_v65_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)) (fun (_v66_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v67_target : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_baseTarget))) => (fun (_v68_copyAndCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_firstWeights
    _v67_target (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_copyCount
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_source))) _v68_copyAndCoordinate))) ((PSigma.fst
    _v6_baseRestriction) _v67_target (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_copyCount (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_source))) _v68_copyAndCoordinate)))))) _v21_row
    _v64_row) ((fun (_v69_target : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_baseTarget))) => (fun (_v70_copyAndCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_secondWeights
    _v69_target (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_copyCount
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_source))) _v70_copyAndCoordinate))) ((PSigma.fst (PSigma.snd
    _v6_baseRestriction)) _v69_target (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_copyCount (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_source))) _v70_copyAndCoordinate)))))) _v22_column
    _v65_column)) ((fun (_v71_target : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_baseTarget))) => (fun (_v72_copyAndCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v9_thirdWeights
    _v71_target (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_copyCount
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_source))) _v72_copyAndCoordinate))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v6_baseRestriction))) _v71_target (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_copyCount (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_source))) _v72_copyAndCoordinate)))))) _v23_depth _v66_depth))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v4_source) _v64_row _v65_column _v66_depth)))))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) ((fun (_v73_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v73_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v74_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v75_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v76_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_copyCount (fun (_v77_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v7_firstWeights _v21_row _v77_copy) (_v8_secondWeights _v22_column _v77_copy)) (_v9_thirdWeights _v23_depth
    _v77_copy))))))))))) _v4_source ((fun (_v78_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v78_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v79_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v80_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v81_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_baseTarget _v21_row _v22_column _v23_depth)))))))) ((fun (_v87_typedProof :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) ((fun (_v82_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v82_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v83_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v84_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v85_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_copyCount (fun (_v86_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v7_firstWeights _v21_row _v86_copy) (_v8_secondWeights _v22_column _v86_copy)) (_v9_thirdWeights _v23_depth
    _v86_copy))))))))))))) => _v87_typedProof) (PSigma.mk (fun (_v88_singleton : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (_v7_firstWeights _v21_row)) (PSigma.mk (fun (_v89_singleton : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (_v8_secondWeights _v22_column)) (PSigma.mk (fun (_v90_singleton : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (_v9_thirdWeights _v23_depth)) (fun (_v91_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v92_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v93_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_copyCount (fun (_v94_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v3_copyCount (fun (_v95_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_copyCount (fun (_v96_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_firstWeights _v21_row _v94_row) (_v8_secondWeights
    _v22_column _v95_column)) (_v9_thirdWeights _v23_depth _v96_depth)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v94_row _v95_column _v96_depth)))))))) (fun (_v97_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v97_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_copyCount (fun (_v98_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v3_copyCount (fun (_v99_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_copyCount (fun (_v100_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_firstWeights _v21_row _v98_row) (_v8_secondWeights
    _v22_column _v99_column)) (_v9_thirdWeights _v23_depth _v100_depth)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_copyCount) _v98_row _v99_column _v100_depth)))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_copyCount (fun (_v101_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_copyCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v7_firstWeights _v21_row _v101_copy) (_v8_secondWeights _v22_column _v101_copy)) (_v9_thirdWeights _v23_depth
    _v101_copy)))) (diagonal_contraction _v1_K _v2_ring _v3_copyCount (_v7_firstWeights _v21_row) (_v8_secondWeights _v22_column)
    (_v9_thirdWeights _v23_depth)))))))))) ((fun (_v106_typedProof :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring _v4_source
    ((fun (_v102_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v102_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v103_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v104_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v105_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_baseTarget _v21_row _v22_column _v23_depth)))))))))) => _v106_typedProof) (PSigma.mk (fun (_v107_singleton :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((PSigma.fst _v6_baseRestriction) _v21_row)) (PSigma.mk (fun
    (_v108_singleton : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((PSigma.fst (PSigma.snd _v6_baseRestriction)) _v22_column))
    (PSigma.mk (fun (_v109_singleton : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((PSigma.fst (PSigma.snd (PSigma.snd _v6_baseRestriction))) _v23_depth)) (fun (_v110_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v111_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v112_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((PSigma.snd (PSigma.snd (PSigma.snd _v6_baseRestriction)))
    _v21_row _v22_column _v23_depth)))))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))

theorem theIndexedNewtonFactorHasItsExactTwoMonomials (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_parameter : _v1_K) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v5_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring _v3_degree _v5_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v5_coefficient))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree)))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree))) (fun
    (_v6_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v7_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring _v3_degree _v7_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v7_coefficient))))) _v6_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v8_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) _v8_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v8_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v9_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree _v3_degree (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v9_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v9_degree)))))) (fun (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v11_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring _v3_degree _v11_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v11_coefficient))))) _v10_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v12_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v12_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring _v3_degree _v3_degree (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v12_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v12_degree)))))) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v14_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring _v3_degree _v14_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v14_coefficient))))) _v13_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v15_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring _v3_degree _v15_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v15_degree)))) (fun (_v16_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring) _v16_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v16_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring _v3_degree _v3_degree (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v16_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v16_degree))))) (fun (_v17_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.right_distrib _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring) _v17_degree) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v3_degree _v3_degree
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) _v17_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v17_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v18_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v3_degree
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    _v18_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v18_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v19_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree _v3_degree (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v19_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v19_degree)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v20_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) _v20_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v20_degree)))) (fun (_v21_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v3_degree _v3_degree
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) _v21_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v21_degree)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v22_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree _v3_degree (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v22_degree)))))) (fun (_v23_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v24_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) _v24_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v24_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v25_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree _v3_degree (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v25_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v25_degree)))))) _v23_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v26_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) _v26_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v26_degree))))) (fun (_v27_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v28_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) _v28_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v28_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v29_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v3_degree _v3_degree (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v29_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v29_degree)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v27_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v30_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v3_degree _v3_degree
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) _v30_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v30_degree)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (evaluateOneDegreeMask _v1_K _v2_ring
    _v3_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) _v4_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v31_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v3_degree _v3_degree
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) _v31_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v31_degree))))) (fun (_v32_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v33_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v3_degree _v3_degree
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) _v33_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v33_degree)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v32_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree)) (evaluateOneDegreeMask _v1_K
    _v2_ring _v3_degree _v3_degree (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v4_parameter _v3_degree))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v4_parameter _v3_degree))) (fun (_v34_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree)))
    _v34_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v35_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v35_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v36_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v36_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero
    _v1_K _v2_ring _v4_parameter))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree))) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree)) (fun (_v37_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v4_parameter _v3_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v37_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v4_parameter _v3_degree)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree))) (fun
    (_v38_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree))
    _v38_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v4_parameter _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree)) (fun
    (_v39_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v39_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v3_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v4_parameter _v3_degree)))))))

def triplingNewtonDifferenceProduct (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_parameter : _v1_K) (_v4_firstOffset : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_numberOfFactors :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_K :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (fun (_v7_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previousTrial : _v1_K)
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v8_previousTrial
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_firstOffset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound)))))))) _v5_numberOfFactors)

theorem theActualNewtonDenominatorCoefficientsEvaluateToTheClearedFactor (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_factorCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_parameter : _v1_K) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_factorCount)) (fun (_v5_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_factorCount)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v3_factorCount _v5_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v4_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_factorCount)) _v5_coefficient))))) = (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_factorCount)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v6_trialBound)) (fun (_v7_coefficient
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v6_trialBound)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v6_trialBound _v7_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v6_trialBound)) _v7_coefficient))))) = (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_trialBound))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v9_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_coefficient)))))
    _v8_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v10_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v11_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_coefficient)))))
    _v10_replaceCoordinate)) (evaluateOneDegreeMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    _v4_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero _v1_K _v2_ring _v4_parameter)) (fun (_v12_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_previousTrial :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)) (fun (_v13_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v12_previousTrialBound _v13_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)) _v13_coefficient))))) = (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_previousTrialBound))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))))) (fun (_v15_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))) (fun (_v16_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) _v16_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))
    _v16_coefficient))))) _v15_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v12_previousTrialBound)) (fun
    (_v17_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v12_previousTrialBound _v17_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)) _v17_coefficient)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) (fun (_v18_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) _v18_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) _v18_coefficient)))))) (fun
    (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))) (fun (_v20_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) _v20_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))
    _v20_coefficient))))) _v19_replaceCoordinate)) (finiteScalarConvolutionEvaluation _v1_K _v2_ring
    (triplingNewtonDenominatorDegree _v12_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound)) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v12_previousTrialBound)
    (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound)) _v4_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingNewtonDenominatorDegree _v12_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) (fun (_v21_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) _v21_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) _v21_coefficient)))))) (fun
    (_v22_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)) (fun (_v23_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v12_previousTrialBound _v23_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)) _v23_coefficient)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) (fun (_v24_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) _v24_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) _v24_coefficient))))))
    _v22_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v12_previousTrialBound)) (fun
    (_v25_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v12_previousTrialBound _v25_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)) _v25_coefficient))))) (fun (_v26_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree
    _v12_previousTrialBound)) (fun (_v27_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v12_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v12_previousTrialBound _v27_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v4_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v12_previousTrialBound)) _v27_coefficient)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) (fun (_v28_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) _v28_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) _v28_coefficient))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v26_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) (fun (_v29_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) _v29_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) _v29_coefficient)))))))) rfl
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v12_previousTrialBound) _v14_previousTrial) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v12_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) (fun (_v30_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) _v30_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) _v30_coefficient))))) (fun
    (_v31_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v12_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound)) (fun (_v32_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceHasTwoExactFiniteMonomials _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) _v32_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) _v32_coefficient))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_previousTrialBound) _v31_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))))
    (theIndexedNewtonFactorHasItsExactTwoMonomials _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) _v4_parameter)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v12_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (fun (_v33_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v4_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v4_parameter _v33_rewriteNatural)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound)) (fun (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v34_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound))))))) _v3_factorCount)

theorem theClearedSeparationPhaseEvaluatesItsShiftedFiniteCoefficients (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_lastCopy :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_maximumShift : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_shift : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_coefficient : _v1_K) (_v7_parameter : _v1_K)
    (_v8_degreeFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shift _v4_maximumShift)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun
    (_v9_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift _v5_shift _v6_coefficient) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    _v3_lastCopy) _v9_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v9_coefficient))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v6_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter _v5_shift)) (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v7_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_maximumShift) (fun (_v10_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift _v5_shift _v6_coefficient _v10_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v7_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift) _v10_coefficient)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (fun (_v11_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_lastCopy)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v3_lastCopy _v11_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v7_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) _v11_coefficient)))))) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun
    (_v13_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift _v5_shift _v6_coefficient) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    _v3_lastCopy) _v13_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v13_coefficient))))) _v12_replaceCoordinate)) (finiteScalarConvolutionEvaluation _v1_K _v2_ring _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift
    _v5_shift _v6_coefficient) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy) _v7_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v6_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter _v5_shift)) (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v7_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v6_coefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter _v5_shift))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (fun (_v14_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_lastCopy)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v3_lastCopy _v14_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v7_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) _v14_coefficient)))))) (fun (_v15_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift) (fun (_v16_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift _v5_shift _v6_coefficient _v16_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v7_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift) _v16_coefficient)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (fun (_v17_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_lastCopy)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v3_lastCopy _v17_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v7_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) _v17_coefficient)))))) _v15_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_maximumShift) (fun (_v18_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift _v5_shift _v6_coefficient _v18_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v7_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift) _v18_coefficient))))) (fun (_v19_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_maximumShift) (fun (_v20_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift _v5_shift _v6_coefficient _v20_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v7_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_maximumShift) _v20_coefficient)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (fun (_v21_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_lastCopy)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v3_lastCopy _v21_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v7_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) _v21_coefficient)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v19_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_lastCopy)) (fun (_v22_coefficient
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy _v22_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) _v22_coefficient)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v6_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter _v5_shift)) (evaluateOneDegreeMask _v1_K
    _v2_ring _v4_maximumShift _v5_shift _v6_coefficient _v7_parameter _v8_degreeFits))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v6_coefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter _v5_shift))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v7_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_lastCopy)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_lastCopy)) (fun (_v23_coefficient
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy _v23_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) _v23_coefficient))))) (fun (_v24_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v6_coefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter _v5_shift))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) (fun (_v25_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (triplingNewtonDenominatorDegree _v3_lastCopy)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonDenominatorHasActualFiniteCoefficients
    _v1_K _v2_ring _v3_lastCopy _v25_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v7_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (triplingNewtonDenominatorDegree _v3_lastCopy)) _v25_coefficient)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v6_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_parameter _v5_shift)) _v24_replaceCoordinate))) rfl
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v7_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_lastCopy) (theActualNewtonDenominatorCoefficientsEvaluateToTheClearedFactor _v1_K _v2_ring _v3_lastCopy _v7_parameter))))

def theExactChargedSeparationCoefficientArray (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_lastCopy : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_maximumShift :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_targetShape : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (_v6_firstLabels : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_targetShape)))
    (_v7_secondGroups : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_targetShape))) (_v8_secondEndpoints :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_targetShape))) (_v9_thirdGroups :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_targetShape))) (_v10_thirdEndpoints :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_targetShape))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_targetShape))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_targetShape))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_targetShape)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) :=
  (fun (_v11_polynomialDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (fun (_v12_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_targetShape))) => (fun (_v13_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_targetShape)))
    => (fun (_v14_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_targetShape))) => (triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree
    _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree
    _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (_v6_firstLabels _v12_first) (_v7_secondGroups _v13_second))
    (triplingGapSubtractsInTheOrderedNaturalRange (_v7_secondGroups _v13_second) (_v6_firstLabels _v12_first)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange (_v6_firstLabels _v12_first)
    (_v7_secondGroups _v13_second)) (triplingGapSubtractsInTheOrderedNaturalRange (_v7_secondGroups _v13_second) (_v6_firstLabels
    _v12_first)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_targetShape _v12_first _v13_second _v14_third)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v6_firstLabels
    _v12_first) (_v8_secondEndpoints _v13_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v9_thirdGroups _v14_third)
    (_v10_thirdEndpoints _v14_third))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)
    _v11_polynomialDegree)))))

def theExactChargedSeparationConstantTensor (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_lastCopy : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_maximumShift :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_targetShape : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (_v6_firstLabels : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_targetShape)))
    (_v7_secondGroups : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_targetShape))) (_v8_secondEndpoints :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_targetShape))) (_v9_thirdGroups :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_targetShape))) (_v10_thirdEndpoints :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_targetShape))) :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) :=
  ((fun (_v11_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v11_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_targetShape) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_targetShape) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_targetShape) (theExactChargedSeparationCoefficientArray _v1_K
    _v2_ring _v3_lastCopy _v4_maximumShift _v5_targetShape _v6_firstLabels _v7_secondGroups _v8_secondEndpoints _v9_thirdGroups
    _v10_thirdEndpoints (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))))))

theorem exchangeTheMiddleScalarFactorsOfTwoProducts (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_first : _v1_K) (_v4_second : _v1_K) (_v5_third : _v1_K)
    (_v6_fourth : _v1_K) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first _v4_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_first _v5_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v6_fourth))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v6_fourth))) (fun (_v7_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first _v4_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth)) _v7_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v5_third _v4_second) _v6_fourth)) (fun (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_first _v4_second) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth))
    _v8_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_second _v5_third) _v6_fourth)) (fun (_v9_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_first _v4_second) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth))
    _v9_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth))) (fun (_v10_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first _v4_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth)) _v10_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v3_first _v4_second
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_second _v5_third) _v6_fourth)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_second (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth)) (fun
    (_v11_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first _v11_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_second _v5_third) _v6_fourth) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v5_third) _v6_fourth) (fun
    (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K _v12_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v5_third) _v6_fourth))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v6_fourth))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v4_second _v5_third _v6_fourth))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v5_third _v4_second) _v6_fourth)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_second _v5_third) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_second _v5_third) _v6_fourth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v13_replaceCoordinate _v6_fourth)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third _v4_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring _v4_second _v5_third)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v6_fourth))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v5_third _v4_second) _v6_fourth) (fun (_v14_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v5_third _v4_second) _v6_fourth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    _v14_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v6_fourth))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v5_third _v4_second _v6_fourth)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_first _v5_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v6_fourth))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first _v5_third)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v6_fourth)) (fun (_v15_replaceCoordinate :
    _v1_K) => (@Eq _v1_K _v15_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first _v5_third)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v6_fourth)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_third
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v6_fourth)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v3_first _v5_third
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_second _v6_fourth))))

opaque triplingExplicitUnitsMultiplyWithTheirWitnesses (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_first : _v1_K) (_v4_second : _v1_K) (_v5_firstUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v3_first)) (_v6_secondUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v4_second)) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first _v4_second)) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v5_firstUnit) (PSigma.fst
    _v6_secondUnit)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    _v6_secondUnit) _v4_second) (fun (_v7_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (PSigma.fst _v5_firstUnit) (PSigma.fst _v6_secondUnit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_first _v4_second)) _v7_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v6_secondUnit) _v4_second)) (fun
    (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v5_firstUnit) (PSigma.fst _v6_secondUnit))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_first _v4_second)) _v8_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst _v5_firstUnit) _v3_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (PSigma.fst _v6_secondUnit) _v4_second)) (fun (_v9_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (PSigma.fst _v5_firstUnit) (PSigma.fst _v6_secondUnit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_first _v4_second)) _v9_replaceCoordinate)) (exchangeTheMiddleScalarFactorsOfTwoProducts _v1_K _v2_ring
    (PSigma.fst _v5_firstUnit) (PSigma.fst _v6_secondUnit) _v3_first _v4_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v6_secondUnit) _v4_second))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v5_firstUnit) _v3_first)
    (fun (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v5_firstUnit) _v3_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v6_secondUnit) _v4_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v6_secondUnit) _v4_second)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (PSigma.snd _v5_firstUnit)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v6_secondUnit) _v4_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst _v6_secondUnit) _v4_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (PSigma.snd _v6_secondUnit)))

opaque theTriplingParameterPowersCarryExplicitUnits (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_unit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v1_K _v2_ring _v3_parameter)) : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_exponent)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_trialBound))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v7_replaceCoordinate : _v1_K) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v7_replaceCoordinate)) ((fun (_v8_typedProof :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v9_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K _v9_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero _v1_K _v2_ring _v3_parameter))) (fun
    (_v10_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previousTrial :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v10_previousTrialBound))) => (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter _v10_previousTrialBound) _v3_parameter) (fun (_v12_replaceCoordinate : _v1_K) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v12_replaceCoordinate))
    (triplingExplicitUnitsMultiplyWithTheirWitnesses _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v10_previousTrialBound) _v3_parameter _v11_previousTrial _v5_unit)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq
    _v1_K _v13_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v10_previousTrialBound) _v3_parameter) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_succ _v1_K
    _v2_ring _v3_parameter _v10_previousTrialBound))))) _v4_exponent)

def triplingNewtonTwistIsASignedUnitMonomial (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_unitParameter : _v1_K) (_v4_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_K :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (fun (_v6_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_previousTrial : _v1_K)
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v7_previousTrial
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v6_previousTrialBound))))) _v4_basisOrder)

opaque theSignedNewtonMonomialUsesOnlyTheParameterInverse (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_unit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v1_K _v2_ring _v3_parameter)) : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v4_basisOrder)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v6_trialBound))) ((fun (_v7_typedProof :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) => _v7_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))) (fun (_v8_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_previousTrial :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K
    _v2_ring _v3_parameter _v8_previousTrialBound))) => (triplingExplicitUnitsMultiplyWithTheirWitnesses _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v8_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v8_previousTrialBound)) _v9_previousTrial ((fun (_v10_typedProof :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v8_previousTrialBound)))) => _v10_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (PSigma.fst (theTriplingParameterPowersCarryExplicitUnits
    _v1_K _v2_ring _v3_parameter _v8_previousTrialBound _v5_unit))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst (theTriplingParameterPowersCarryExplicitUnits
    _v1_K _v2_ring _v3_parameter _v8_previousTrialBound _v5_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v8_previousTrialBound)) (fun (_v11_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (PSigma.fst (theTriplingParameterPowersCarryExplicitUnits _v1_K _v2_ring _v3_parameter _v8_previousTrialBound
    _v5_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v8_previousTrialBound)))
    _v11_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_mul_neg _v1_K _v2_ring (PSigma.fst
    (theTriplingParameterPowersCarryExplicitUnits _v1_K _v2_ring _v3_parameter _v8_previousTrialBound _v5_unit))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v8_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (PSigma.snd (theTriplingParameterPowersCarryExplicitUnits
    _v1_K _v2_ring _v3_parameter _v8_previousTrialBound _v5_unit)))))))) _v4_basisOrder)

theorem thePhaseBalanceIsGapSquaredWhenTheFirstIndexIsHigher (_v1_groupIndex : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_secondIndex : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_gap :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v4_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)) _v4_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v5_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)) _v5_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v6_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)) _v6_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v7_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)) _v7_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v8_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)) _v8_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)) _v9_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v10_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v2_secondIndex)) _v10_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v2_secondIndex)) (fun (_v11_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)) _v11_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap)) (fun (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap))) (fun (_v13_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) _v13_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap) _v3_gap)) (fun (_v14_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap)) _v14_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap) _v1_groupIndex _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap) _v3_gap)) (fun (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap) _v3_gap)) _v15_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    _v1_groupIndex) (fun (_v16_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap) _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)
    _v3_gap)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v3_gap) _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v3_gap))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap) _v3_gap) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap) _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) _v17_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap) _v3_gap)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap))) _v18_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v3_gap))) (fun (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap))) _v19_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_gap))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v3_gap)) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_gap)) _v21_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add _v1_groupIndex
    _v1_groupIndex _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v3_gap)
    (fun (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex) _v22_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_groupIndex _v3_gap))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v3_gap)) (fun (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) _v23_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add
    _v3_gap _v1_groupIndex _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex) (fun (_v24_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) _v24_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex)) (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v2_secondIndex) _v25_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex _v1_groupIndex)) (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex)) _v26_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add _v2_secondIndex
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex _v1_groupIndex)) (fun (_v27_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex _v1_groupIndex)) _v27_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex
    _v1_groupIndex) (fun (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v28_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_secondIndex _v1_groupIndex)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_secondIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex
    _v1_groupIndex) (fun (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) _v29_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_secondIndex _v1_groupIndex)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) _v30_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) _v31_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun (_v32_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))
    _v32_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v33_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v33_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) _v34_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v35_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v36_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) _v36_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (fun (_v37_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v37_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v38_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v39_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) _v39_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v40_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v40_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v41_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) _v41_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (fun (_v42_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v42_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v43_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v43_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v44_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v44_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v45_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) _v45_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v46_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v46_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v47_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) _v47_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v48_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v48_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v49_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v49_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) _v50_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v51_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v52_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) _v52_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (fun (_v53_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v53_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v54_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) _v54_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v56_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) _v56_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (fun (_v57_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v57_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v58_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v58_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v59_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v59_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v60_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v60_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v61_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v61_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun
    (_v62_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v62_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun (_v63_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v63_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v64_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (fun (_v65_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v65_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))))) (fun
    (_v66_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v66_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)))))) (fun (_v67_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v67_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)))))) (fun (_v68_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v68_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v69_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v69_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))) (fun (_v70_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v70_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)) (fun (_v71_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) _v71_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))) (fun (_v72_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)) _v72_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex)) (fun (_v73_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)) _v73_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap) _v1_groupIndex)) (fun (_v74_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex)) _v74_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap) _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap) _v1_groupIndex)) (fun (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap) _v1_groupIndex)) _v75_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)
    _v1_groupIndex) (fun (_v76_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap) _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v76_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)
    _v1_groupIndex)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex
    _v3_gap) _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)
    _v1_groupIndex) (fun (_v77_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap) _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap)) _v77_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex
    _v3_gap) _v1_groupIndex))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))) _v78_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap))) (fun (_v79_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))) _v79_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)) (fun (_v80_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v80_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v3_gap)) (fun (_v81_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap)) _v81_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add _v1_groupIndex
    _v2_secondIndex _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v3_gap)
    (fun (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex) _v82_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_groupIndex _v3_gap))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)) (fun (_v83_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_secondIndex _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) _v83_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v3_gap)) (fun (_v84_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_secondIndex _v3_gap)) _v84_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add _v1_groupIndex
    _v2_secondIndex _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v3_gap)
    (fun (_v85_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex) _v85_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_groupIndex _v3_gap)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (fun (_v86_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v86_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v87_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex) _v87_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))) (fun (_v88_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) _v88_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v89_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) _v89_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (fun (_v90_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) _v90_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (fun (_v91_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) _v91_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))))) (fun (_v92_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v1_groupIndex) _v92_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (fun (_v93_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))))) _v93_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (fun (_v94_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v94_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (fun (_v95_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) _v95_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (fun (_v96_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v96_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))) (fun (_v97_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex) _v97_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (fun (_v98_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v1_groupIndex) _v98_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (fun (_v99_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) _v99_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v100_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) _v100_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v101_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v101_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v102_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) _v102_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (fun (_v103_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v103_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))) (fun
    (_v104_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) _v104_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))) (fun (_v105_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v105_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))) (fun (_v106_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) _v106_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v107_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v107_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun (_v108_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)))))) _v108_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun (_v109_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v109_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun (_v110_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) _v110_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (fun (_v111_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v111_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex))))) (fun (_v112_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v112_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun (_v113_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex) _v113_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v114_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) _v114_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v115_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v115_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v116_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex))) _v116_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (fun (_v117_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v117_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun (_v118_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) _v118_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun (_v119_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex) _v119_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun (_v120_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v120_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)) (fun (_v121_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) _v121_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)) (fun (_v122_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v122_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)) (fun (_v123_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)) _v123_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v124_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v124_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v125_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v125_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v126_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) _v126_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v127_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v127_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v128_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) _v128_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (fun (_v129_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v129_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v130_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v130_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v131_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v131_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun
    (_v132_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) _v132_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun
    (_v133_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v133_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) (fun
    (_v134_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))) _v134_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (fun (_v135_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v135_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v136_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    _v136_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v137_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) _v137_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v138_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v138_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) (fun
    (_v139_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))) _v139_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (fun (_v140_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v140_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v141_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))) _v141_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v142_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v142_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) (fun
    (_v143_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))) _v143_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gap _v3_gap)) (fun (_v144_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v144_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_groupIndex _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v3_gap)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gap _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v2_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v2_secondIndex))))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
