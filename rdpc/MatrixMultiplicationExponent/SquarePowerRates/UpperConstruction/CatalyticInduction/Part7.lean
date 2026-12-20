import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part6

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

def midpointGroupedFirstPayloadReadsItsBinarySector (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_binaryCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_groupedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)))) :=
  (xmlSumElim% ((fun (_v10_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v8_symbol))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v12_sectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v11_replaceCoordinate))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))) (fun
    (_v13_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_groupedCoordinate)) _v13_shortFactorRank)) _v8_symbol _v10_firstIndex))) ((fun (_v15_laterIndex : (PSigma (fun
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)))))
    (xmlSumElim% ((fun (_v18_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v15_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v20_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v19_replaceCoordinate)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))) (fun (_v21_longFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_groupedCoordinate)) _v21_longFactorRank)) (PSigma.fst _v15_laterIndex) _v18_firstIndex))) ((fun (_v23_laterIndex : (PSigma
    (fun (_v22_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_tailOrdinal) = (PSigma.fst _v15_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v23_laterIndex)) (fun (_v24_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v25_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v24_replaceCoordinate)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀
    (_v26_sectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v23_laterIndex)))))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))
    (PSigma.fst _v23_laterIndex)) (PSigma.fst _v15_laterIndex) (PSigma.snd _v23_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v15_laterIndex)))) _v8_symbol (PSigma.snd _v15_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_symbol)))

def midpointGroupedSecondPayloadReadsItsBinarySector (_v1_K : Type) (_v2_ring :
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)))) :=
  (xmlSumElim% ((fun (_v10_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v8_symbol))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v12_sectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v11_replaceCoordinate))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))) (fun
    (_v13_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor)))
    ((thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_groupedCoordinate)) _v13_shortFactorRank))))) _v8_symbol _v10_firstIndex))) ((fun (_v15_laterIndex : (PSigma (fun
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)))))
    (xmlSumElim% ((fun (_v18_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v15_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v20_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v19_replaceCoordinate)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))) (fun (_v21_longFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterPredecessor)))
    ((thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_groupedCoordinate)) _v21_longFactorRank))))) (PSigma.fst _v15_laterIndex) _v18_firstIndex))) ((fun (_v23_laterIndex :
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
    _v24_replaceCoordinate)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀
    (_v26_sectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v23_laterIndex)))))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))
    (PSigma.fst _v23_laterIndex)) (PSigma.fst _v15_laterIndex) (PSigma.snd _v23_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v15_laterIndex)))) _v8_symbol (PSigma.snd _v15_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_symbol)))

def midpointGroupedThirdPayloadReadsItsBinarySector (_v1_K : Type) (_v2_ring :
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)))) :=
  (xmlSumElim% ((fun (_v10_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v8_symbol))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v12_sectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v11_replaceCoordinate))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))) (fun
    (_v13_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterPredecessor)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterPredecessor))))
    ((thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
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
    _v7_groupedCoordinate)) _v13_shortFactorRank))))) _v8_symbol _v10_firstIndex))) ((fun (_v15_laterIndex : (PSigma (fun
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)))))
    (xmlSumElim% ((fun (_v18_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v15_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v20_sectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v19_replaceCoordinate)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))) (fun (_v21_longFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterPredecessor)) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterPredecessor)))) ((thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_groupedCoordinate)) _v21_longFactorRank))))) (PSigma.fst _v15_laterIndex) _v18_firstIndex))) ((fun (_v23_laterIndex :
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
    _v24_replaceCoordinate)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀
    (_v26_sectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v23_laterIndex)))))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))))
    (PSigma.fst _v23_laterIndex)) (PSigma.fst _v15_laterIndex) (PSigma.snd _v23_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v15_laterIndex)))) _v8_symbol (PSigma.snd _v15_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_symbol)))

theorem midpointPackedSectorFactorIsTheActualEarlierConvolution (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_binaryCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_firstPayload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v8_secondPayload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v9_thirdPayload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v10_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v11_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts _v10_symbol))) : ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    (midpointGroupedFirstPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_firstPayload _v10_symbol _v11_rank) (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v8_secondPayload _v10_symbol _v11_rank)
    (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v9_thirdPayload _v10_symbol _v11_rank)) = ((xmlSumElim% ((fun (_v12_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v10_symbol)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v13_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v14_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v13_replaceCoordinate))), _v1_K)) (fun
    (_v15_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v15_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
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
    _v8_secondPayload)) _v15_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v15_shortFactorRank))) _v10_symbol _v12_firstIndex))) ((fun (_v17_laterIndex : (PSigma (fun
    (_v16_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v16_tailOrdinal) = _v10_symbol)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v17_laterIndex)) (fun (_v18_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v19_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts _v18_replaceCoordinate))), _v1_K)) (xmlSumElim% ((fun (_v20_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v17_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v21_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v22_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v21_replaceCoordinate)))), _v1_K)) (fun (_v23_longFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v23_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    _v8_secondPayload)) _v23_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v23_longFactorRank))) (PSigma.fst _v17_laterIndex) _v20_firstIndex))) ((fun (_v25_laterIndex : (PSigma
    (fun (_v24_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v24_tailOrdinal) = (PSigma.fst _v17_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v25_laterIndex)) (fun (_v26_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v27_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v26_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v28_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v25_laterIndex)))))), _v1_K) (PSigma.fst _v25_laterIndex)) (PSigma.fst _v17_laterIndex) (PSigma.snd _v25_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v17_laterIndex)))) _v10_symbol (PSigma.snd _v17_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v10_symbol))) _v11_rank)) :=
  ((xmlSumElim% ((fun (_v29_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v10_symbol))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v30_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v31_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v30_replaceCoordinate))),
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius) (midpointGroupedFirstPayloadReadsItsBinarySector _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v7_firstPayload _v30_replaceCoordinate _v31_rank)
    (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v8_secondPayload _v30_replaceCoordinate _v31_rank) (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K
    _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v9_thirdPayload _v30_replaceCoordinate
    _v31_rank)) = ((xmlSumElim% ((fun (_v32_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    _v30_replaceCoordinate)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v33_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v34_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts _v33_replaceCoordinate))), _v1_K)) (fun (_v35_shortFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v35_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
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
    _v8_secondPayload)) _v35_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v35_shortFactorRank))) _v30_replaceCoordinate _v32_firstIndex))) ((fun (_v37_laterIndex : (PSigma (fun
    (_v36_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v36_tailOrdinal) = _v30_replaceCoordinate)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v37_laterIndex)) (fun (_v38_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v39_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts _v38_replaceCoordinate))), _v1_K)) (xmlSumElim% ((fun (_v40_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v37_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v41_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v42_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v41_replaceCoordinate)))), _v1_K)) (fun (_v43_longFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v43_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    _v8_secondPayload)) _v43_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v43_longFactorRank))) (PSigma.fst _v37_laterIndex) _v40_firstIndex))) ((fun (_v45_laterIndex : (PSigma
    (fun (_v44_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v44_tailOrdinal) = (PSigma.fst _v37_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v45_laterIndex)) (fun (_v46_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v47_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v46_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v48_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v45_laterIndex)))))), _v1_K) (PSigma.fst _v45_laterIndex)) (PSigma.fst _v37_laterIndex) (PSigma.snd _v45_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v37_laterIndex)))) _v30_replaceCoordinate (PSigma.snd _v37_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v30_replaceCoordinate))) _v31_rank)))) (fun (_v49_shortRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (MidpointBasis.midpointMatchedShortSectorIsTheActualConvolutionCoefficient _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v49_shortRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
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
    _v8_secondPayload)) _v49_shortRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v49_shortRank))) _v10_symbol _v29_firstIndex))) ((fun (_v51_laterIndex : (PSigma (fun (_v50_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v50_tailOrdinal) = _v10_symbol)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v51_laterIndex)) (fun (_v52_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v53_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts _v52_replaceCoordinate))), ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    (midpointGroupedFirstPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_firstPayload _v52_replaceCoordinate _v53_rank) (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K
    _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v8_secondPayload _v52_replaceCoordinate
    _v53_rank) (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_binaryCounts _v9_thirdPayload _v52_replaceCoordinate _v53_rank)) = ((xmlSumElim% ((fun (_v54_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v52_replaceCoordinate)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v55_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v56_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v55_replaceCoordinate))), _v1_K)) (fun
    (_v57_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v57_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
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
    _v8_secondPayload)) _v57_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v57_shortFactorRank))) _v52_replaceCoordinate _v54_firstIndex))) ((fun (_v59_laterIndex : (PSigma (fun
    (_v58_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v58_tailOrdinal) = _v52_replaceCoordinate)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v59_laterIndex)) (fun (_v60_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v61_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts _v60_replaceCoordinate))), _v1_K)) (xmlSumElim% ((fun (_v62_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v59_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v63_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v64_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v63_replaceCoordinate)))), _v1_K)) (fun (_v65_longFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v65_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    _v8_secondPayload)) _v65_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v65_longFactorRank))) (PSigma.fst _v59_laterIndex) _v62_firstIndex))) ((fun (_v67_laterIndex : (PSigma
    (fun (_v66_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v66_tailOrdinal) = (PSigma.fst _v59_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v67_laterIndex)) (fun (_v68_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v69_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v68_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v70_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v67_laterIndex)))))), _v1_K) (PSigma.fst _v67_laterIndex)) (PSigma.fst _v59_laterIndex) (PSigma.snd _v67_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v59_laterIndex)))) _v52_replaceCoordinate (PSigma.snd _v59_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v52_replaceCoordinate))) _v53_rank)))) (xmlSumElim% ((fun
    (_v71_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v51_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v72_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v73_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate)))), ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    (midpointGroupedFirstPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_firstPayload (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate) _v73_rank) (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v8_secondPayload (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate) _v73_rank) (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v9_thirdPayload (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate) _v73_rank)) = ((xmlSumElim% ((fun (_v74_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v75_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v76_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts _v75_replaceCoordinate))), _v1_K)) (fun (_v77_shortFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v77_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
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
    _v8_secondPayload)) _v77_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v77_shortFactorRank))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate) _v74_firstIndex))) ((fun (_v79_laterIndex : (PSigma (fun (_v78_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v78_tailOrdinal) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v79_laterIndex)) (fun (_v80_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v81_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts _v80_replaceCoordinate))), _v1_K)) (xmlSumElim% ((fun (_v82_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v79_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v83_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v84_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v83_replaceCoordinate)))), _v1_K)) (fun (_v85_longFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v85_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    _v8_secondPayload)) _v85_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v85_longFactorRank))) (PSigma.fst _v79_laterIndex) _v82_firstIndex))) ((fun (_v87_laterIndex : (PSigma
    (fun (_v86_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v86_tailOrdinal) = (PSigma.fst _v79_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v87_laterIndex)) (fun (_v88_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v89_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v88_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v90_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v87_laterIndex)))))), _v1_K) (PSigma.fst _v87_laterIndex)) (PSigma.fst _v79_laterIndex) (PSigma.snd _v87_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v79_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate) (PSigma.snd _v79_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v72_replaceCoordinate)))) _v73_rank)))) (fun (_v91_longRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (MidpointBasis.midpointMatchedLongSectorIsTheActualConvolutionCoefficient _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v91_longRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    _v8_secondPayload)) _v91_longRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v91_longRank))) (PSigma.fst _v51_laterIndex) _v71_firstIndex))) ((fun (_v93_laterIndex : (PSigma (fun
    (_v92_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v92_tailOrdinal) = (PSigma.fst _v51_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v93_laterIndex)) (fun (_v94_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v95_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v94_replaceCoordinate)))),
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius) (midpointGroupedFirstPayloadReadsItsBinarySector _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v7_firstPayload
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v94_replaceCoordinate) _v95_rank)
    (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v8_secondPayload (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v94_replaceCoordinate) _v95_rank) (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v9_thirdPayload (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v94_replaceCoordinate) _v95_rank)) = ((xmlSumElim% ((fun (_v96_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v94_replaceCoordinate))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v97_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v98_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts _v97_replaceCoordinate))), _v1_K)) (fun (_v99_shortFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v99_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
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
    _v8_secondPayload)) _v99_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v99_shortFactorRank))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v94_replaceCoordinate) _v96_firstIndex))) ((fun (_v101_laterIndex : (PSigma (fun (_v100_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v100_tailOrdinal) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v94_replaceCoordinate))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v101_laterIndex)) (fun (_v102_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v103_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v102_replaceCoordinate))), _v1_K)) (xmlSumElim% ((fun
    (_v104_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v101_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v105_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v106_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v105_replaceCoordinate)))), _v1_K)) (fun (_v107_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v107_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    _v8_secondPayload)) _v107_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v107_longFactorRank))) (PSigma.fst _v101_laterIndex) _v104_firstIndex))) ((fun (_v109_laterIndex : (PSigma
    (fun (_v108_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v108_tailOrdinal) = (PSigma.fst _v101_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v109_laterIndex)) (fun (_v110_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v111_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v110_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v112_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v109_laterIndex)))))), _v1_K) (PSigma.fst _v109_laterIndex)) (PSigma.fst _v101_laterIndex) (PSigma.snd _v109_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v101_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v94_replaceCoordinate) (PSigma.snd _v101_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v94_replaceCoordinate)))) _v95_rank))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v113_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v93_laterIndex)))))), ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    (midpointGroupedFirstPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_binaryCounts _v7_firstPayload (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v93_laterIndex))) _v113_rank) (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v8_secondPayload (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v93_laterIndex))) _v113_rank) (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius _v6_binaryCounts _v9_thirdPayload (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v93_laterIndex))) _v113_rank)) = ((xmlSumElim% ((fun (_v114_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v93_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v115_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v116_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v115_replaceCoordinate))), _v1_K)) (fun
    (_v117_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v117_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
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
    _v8_secondPayload)) _v117_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v117_shortFactorRank))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v93_laterIndex))) _v114_firstIndex))) ((fun (_v119_laterIndex : (PSigma (fun (_v118_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v118_tailOrdinal) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v93_laterIndex))))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v119_laterIndex)) (fun (_v120_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v121_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts _v120_replaceCoordinate))), _v1_K)) (xmlSumElim% ((fun
    (_v122_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v119_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v123_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v124_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v123_replaceCoordinate)))), _v1_K)) (fun (_v125_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v7_firstPayload)) _v125_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    _v8_secondPayload)) _v125_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_thirdPayload)) _v125_longFactorRank))) (PSigma.fst _v119_laterIndex) _v122_firstIndex))) ((fun (_v127_laterIndex : (PSigma
    (fun (_v126_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v126_tailOrdinal) = (PSigma.fst _v119_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v127_laterIndex)) (fun (_v128_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v129_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v128_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v130_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v127_laterIndex)))))), _v1_K) (PSigma.fst _v127_laterIndex)) (PSigma.fst _v119_laterIndex) (PSigma.snd _v127_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v119_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v93_laterIndex))) (PSigma.snd _v119_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v93_laterIndex)))))) _v113_rank))) (PSigma.fst
    _v93_laterIndex)) (PSigma.fst _v51_laterIndex) (PSigma.snd _v93_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v51_laterIndex)))) _v10_symbol (PSigma.snd _v51_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v10_symbol))) _v11_rank)

opaque aTransportedWordSectorEnumerationHasBothExactRankInverses (_v1_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_test : (rdpc.MatrixMultiplicationExponent.FiniteData.Array Bool
    _v1_wordLength)) (_v3_sectorCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_actualCount :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v1_wordLength _v2_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test)) = _v3_sectorCount)) : (PSigma (fun
    (_v5_actualPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_wordLength) _v3_sectorCount)) => (PSigma (fun (_v7_firstCoordinate : (∀ (_v6_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sectorCount)), ((_v2_test (_v5_actualPosition _v6_rank)) = true))) =>
    (PSigma (fun (_v10_rankOfPosition : (∀ (_v8_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)), (∀
    (_v9_passingFlag : ((_v2_test _v8_position) = true)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sectorCount)))) =>
    (PSigma (fun (_v13_firstCoordinate : (∀ (_v11_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)),
    (∀ (_v12_passingFlag : ((_v2_test _v11_position) = true)), ((_v5_actualPosition (_v10_rankOfPosition _v11_position
    _v12_passingFlag)) = _v11_position)))) => (∀ (_v14_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sectorCount)),
    (∀ (_v15_passingFlag : ((_v2_test (_v5_actualPosition _v14_rank)) = true)), ((_v10_rankOfPosition (_v5_actualPosition
    _v14_rank) _v15_passingFlag) = _v14_rank))))))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    _v1_wordLength _v2_test (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test)) (fun
    (_v16_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v17_actualPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)
    _v16_rewriteNatural)) => (PSigma (fun (_v19_firstCoordinate : (∀ (_v18_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_rewriteNatural)), ((_v2_test (_v17_actualPosition _v18_rank)) = true)))
    => (PSigma (fun (_v22_rankOfPosition : (∀ (_v20_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)),
    (∀ (_v21_passingFlag : ((_v2_test _v20_position) = true)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v16_rewriteNatural)))) => (PSigma (fun (_v25_firstCoordinate : (∀ (_v23_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)), (∀ (_v24_passingFlag : ((_v2_test _v23_position) = true)),
    ((_v17_actualPosition (_v22_rankOfPosition _v23_position _v24_passingFlag)) = _v23_position)))) => (∀ (_v26_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_rewriteNatural)), (∀ (_v27_passingFlag : ((_v2_test
    (_v17_actualPosition _v26_rank)) = true)), ((_v22_rankOfPosition (_v17_actualPosition _v26_rank) _v27_passingFlag) =
    _v26_rank)))))))))))) ((fun (_v39_typedProof : (PSigma (fun (_v28_actualPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v1_wordLength _v2_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test)))) => (PSigma (fun (_v30_firstCoordinate :
    (∀ (_v29_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    _v1_wordLength _v2_test (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test)))), ((_v2_test
    (_v28_actualPosition _v29_rank)) = true))) => (PSigma (fun (_v33_rankOfPosition : (∀ (_v31_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)), (∀ (_v32_passingFlag : ((_v2_test _v31_position) = true)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v1_wordLength
    _v2_test (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test)))))) => (PSigma (fun
    (_v36_firstCoordinate : (∀ (_v34_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)), (∀
    (_v35_passingFlag : ((_v2_test _v34_position) = true)), ((_v28_actualPosition (_v33_rankOfPosition _v34_position
    _v35_passingFlag)) = _v34_position)))) => (∀ (_v37_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v1_wordLength _v2_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test)))), (∀ (_v38_passingFlag : ((_v2_test
    (_v28_actualPosition _v37_rank)) = true)), ((_v33_rankOfPosition (_v28_actualPosition _v37_rank) _v38_passingFlag) =
    _v37_rank)))))))))))) => _v39_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt _v1_wordLength
    _v2_test (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_passes _v1_wordLength _v2_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank _v1_wordLength _v2_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredAt_rank _v1_wordLength _v2_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test))
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredRank_at _v1_wordLength _v2_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength _v2_test))))))) _v3_sectorCount _v4_actualCount)

theorem aSuccessfulTriplingCountTestReturnsItsExactEquality (_v1_observedCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_expectedCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_testPassed : ((xmlSumElim% ((fun (_v3_leftCase :
    (_v1_observedCount = _v2_expectedCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v4_rightCase : (((_v1_observedCount = _v2_expectedCount) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_observedCount _v2_expectedCount))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :
    (_v1_observedCount = _v2_expectedCount) :=
  ((xmlSumRec% ((fun (_v11_sectorDecision : (xmlCoproduct% ((_v1_observedCount = _v2_expectedCount)) ((((_v1_observedCount =
    _v2_expectedCount) → False) : Prop)))) => ((((xmlSumElim% ((fun (_v12_leftCase : (_v1_observedCount = _v2_expectedCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v13_rightCase : (((_v1_observedCount = _v2_expectedCount) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v11_sectorDecision)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) →
    (_v1_observedCount = _v2_expectedCount)) : Prop))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    _v1_observedCount _v2_expectedCount)) ((fun (_v6_insideSector : (_v1_observedCount = _v2_expectedCount)) => (fun
    (_v7_testPassed : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v6_insideSector))) ((fun (_v8_outsideSector :
    (((_v1_observedCount = _v2_expectedCount) → False) : Prop)) => (fun (_v9_testPassed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@False.elim (_v1_observedCount = _v2_expectedCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v10_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v9_testPassed))))))) _v5_testPassed)

def triplingNaturalCutIsAnExecutableDecision (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left) _v2_right))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_right _v1_left))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v4_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_trialBound) _v4_second)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_second _v3_trialBound))))) (fun
    (_v5_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v6_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_trialBound)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v6_trialBound rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    _v7_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v7_previousTrialBound)))))) _v5_second))
    (fun (_v9_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previousTrial : (∀ (_v10_second
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v10_second))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_second _v9_previousTrialBound))))) => (fun (_v12_second :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v13_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)) _v13_trialBound))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v13_trialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound))))) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound)))) (fun (_v14_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v15_previousTrial : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound)) _v14_previousTrialBound)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v14_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))) => (xmlSumElim%
    ((fun (_v16_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound)) => (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound _v16_leftCase))))) ((fun (_v17_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v14_previousTrialBound _v9_previousTrialBound)) => (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v14_previousTrialBound _v9_previousTrialBound _v17_rightCase)))))
    ((_v11_previousTrial _v14_previousTrialBound))))) _v12_second)))) _v1_left) _v2_right)

theorem everyExactCountTestPassedWhenTheirProductIsOne (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_factors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v1_length)) (_v4_bounded : (∀ (_v3_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v2_factors _v3_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v5_productIsOne : ((scheduleProduct _v1_length _v2_factors) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) : ((∀ (_v6_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_length)), ((_v2_factors _v6_factor) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) : Prop) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v8_factors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_trialBound)), (∀ (_v10_bounded : (∀ (_v9_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_trialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (_v8_factors _v9_position) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))), (∀ (_v11_productIsOne : ((scheduleProduct _v7_trialBound
    _v8_factors) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))), ((∀ (_v12_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_trialBound)), ((_v8_factors _v12_factor) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) : Prop))))) (fun (_v13_factors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v15_bounded : (∀ (_v14_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v13_factors _v14_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v16_productIsOne : ((scheduleProduct rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_factors) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v17_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim ((_v13_factors _v17_factor) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v17_factor))))) (fun (_v18_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v24_previousTrial
    : (∀ (_v19_factors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v18_previousTrialBound)), (∀ (_v21_bounded : (∀ (_v20_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v18_previousTrialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v19_factors _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))), (∀
    (_v22_productIsOne : ((scheduleProduct _v18_previousTrialBound _v19_factors) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))), ((∀
    (_v23_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)), ((_v19_factors _v23_factor) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) : Prop))))) =>
    (fun (_v25_factors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound))) => (fun (_v27_bounded : (∀ (_v26_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound))), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v25_factors _v26_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v28_productIsOne : ((scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    _v25_factors) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v29_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound))) => (xmlSumElim% ((fun (_v30_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound) = _v29_factor)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound) (fun (_v31_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound))) => ((_v25_factors _v31_replaceCoordinate) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (xmlSumElim% ((fun (_v32_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v27_bounded
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) _v32_leftCase))) ((fun (_v33_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim ((_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound
    (fun (_v34_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v34_tailIndex))))) (fun (_v35_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v35_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound (fun (_v36_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v36_tailIndex))))) (fun (_v37_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v37_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound
    (fun (_v38_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v38_tailIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v28_productIsOne) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (scheduleProduct _v18_previousTrialBound (fun (_v39_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v39_tailIndex))))) (fun (_v40_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound (fun (_v41_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v41_tailIndex))))) _v40_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) (fun (_v42_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound (fun (_v43_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v43_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v42_rewriteNatural (scheduleProduct _v18_previousTrialBound (fun
    (_v44_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v44_tailIndex))))))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) _v33_rightCase))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul (scheduleProduct
    _v18_previousTrialBound (fun (_v45_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) =>
    (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v45_tailIndex)))))))))))
    ((triplingNaturalCutIsAnExecutableDecision rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound))))) _v29_factor _v30_firstIndex))) ((fun
    (_v47_laterIndex : (PSigma (fun (_v46_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v18_previousTrialBound)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound
    _v46_tailOrdinal) = _v29_factor)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound (PSigma.fst _v47_laterIndex)) (fun
    (_v48_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound))) => ((_v25_factors _v48_replaceCoordinate) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v24_previousTrial (fun (_v49_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) =>
    (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v49_tailIndex))) (fun
    (_v50_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v27_bounded
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v50_factor))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (scheduleProduct
    _v18_previousTrialBound (fun (_v51_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) =>
    (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v51_tailIndex))))) (fun
    (_v52_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v18_previousTrialBound (fun (_v53_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v53_tailIndex)))) _v52_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (scheduleProduct
    _v18_previousTrialBound (fun (_v54_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) =>
    (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v54_tailIndex))))) (fun
    (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (scheduleProduct
    _v18_previousTrialBound (fun (_v56_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) =>
    (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v56_tailIndex))))))) rfl
    (scheduleProduct _v18_previousTrialBound (fun (_v57_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v18_previousTrialBound)) => (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound
    _v57_tailIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (scheduleProduct _v18_previousTrialBound (fun
    (_v58_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v58_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound
    (fun (_v59_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v59_tailIndex))))) (fun (_v60_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (scheduleProduct _v18_previousTrialBound (fun (_v61_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v61_tailIndex))))) _v60_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v62_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (scheduleProduct _v18_previousTrialBound (fun (_v63_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v63_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v62_rewriteNatural (scheduleProduct _v18_previousTrialBound (fun
    (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v64_tailIndex))))))) rfl (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)) (fun (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v65_rewriteNatural (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumElim%
    ((fun (_v66_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v27_bounded
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) _v66_leftCase))) ((fun (_v67_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim ((_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound
    (fun (_v68_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v68_tailIndex))))) (fun (_v69_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v69_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound (fun (_v70_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v70_tailIndex))))) (fun (_v71_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v71_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound
    (fun (_v72_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v72_tailIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v28_productIsOne) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (scheduleProduct _v18_previousTrialBound (fun (_v73_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v73_tailIndex))))) (fun (_v74_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound (fun (_v75_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v75_tailIndex))))) _v74_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) (fun (_v76_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previousTrialBound)) (scheduleProduct _v18_previousTrialBound (fun (_v77_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v77_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v76_rewriteNatural (scheduleProduct _v18_previousTrialBound (fun
    (_v78_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) => (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v78_tailIndex))))))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)) _v67_rightCase))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul (scheduleProduct
    _v18_previousTrialBound (fun (_v79_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previousTrialBound)) =>
    (_v25_factors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previousTrialBound _v79_tailIndex)))))))))))
    ((triplingNaturalCutIsAnExecutableDecision rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v25_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previousTrialBound)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v28_productIsOne)) (PSigma.fst _v47_laterIndex)) _v29_factor (PSigma.snd _v47_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v18_previousTrialBound _v29_factor))))))))) _v1_length)
    _v2_factors _v4_bounded _v5_productIsOne)

def theMidpointBinaryWordMaskIsTheExactCountTestProduct (_v1_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_counts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v3_code : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_wordLength))) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v4_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v8_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v5_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v6_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v5_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v7_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v5_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_symbol)))))) = (_v2_counts _v4_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v12_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v9_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v10_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v9_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v11_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v9_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v9_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_symbol)))))) = (_v2_counts _v4_symbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_wordLength (fun (_v13_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v14_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v13_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_symbol)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v15_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v13_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v13_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_symbol)))))) (_v2_counts _v4_symbol))))))

def theMidpointBinaryWordSelectionUsesItsExecutableCountTest (_v1_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_counts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array Bool
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_wordLength)) :=
  (fun (_v3_wordCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) => (xmlSumElim% ((fun (_v4_leftCase :
    ((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_wordCode) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => true))
    ((fun (_v5_rightCase : ((((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_wordCode) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_wordCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))

theorem theProductOfTernaryCountTestsIsAtMostOne (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_length))
    (_v4_pointwiseBound : (∀ (_v3_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v2_weights _v3_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct _v1_length _v2_weights)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_trialBound)), (∀ (_v8_eachBounded : (∀ (_v7_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_trialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (_v6_weights _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (scheduleProduct _v5_trialBound _v6_weights) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v9_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v11_eachBounded : (∀ (_v10_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v9_weights _v10_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v12_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v16_previousTrial : (∀ (_v13_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v12_previousTrialBound)), (∀ (_v15_eachBounded : (∀ (_v14_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v13_weights _v14_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct _v12_previousTrialBound _v13_weights)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun
    (_v17_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))) => (fun (_v19_eachBounded : (∀
    (_v18_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound))), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v17_weights _v18_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (_v17_weights (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v12_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (scheduleProduct _v12_previousTrialBound (fun (_v20_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v17_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v20_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (_v19_eachBounded (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound)) (_v16_previousTrial (fun
    (_v21_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v17_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v21_tailIndex))) (fun (_v22_suffixPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v19_eachBounded
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v22_suffixPosition))))))))) _v1_length)
    _v2_weights _v4_pointwiseBound)

theorem eachSelectedMidpointWordHasTheActualPrescribedBinaryCounts (_v1_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_counts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v3_code :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) (_v4_passingFlag :
    (((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts) _v3_code) = true)) : ((∀ (_v5_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v6_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v7_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v6_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v8_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v6_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v6_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v5_symbol)))))) = (_v2_counts _v5_symbol))) : Prop) :=
  (fun (_v9_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (aSuccessfulTriplingCountTestReturnsItsExactEquality (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun
    (_v10_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v11_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v10_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v12_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v10_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v10_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v9_symbol)))))) (_v2_counts _v9_symbol) (everyExactCountTestPassedWhenTheirProductIsOne
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v13_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v17_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v14_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v15_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v14_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v16_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v14_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v14_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_symbol)))))) = (_v2_counts _v13_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v21_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v18_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v19_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v18_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v20_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v18_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v18_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_symbol)))))) = (_v2_counts _v13_symbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_wordLength (fun (_v22_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v23_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v22_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_symbol)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v24_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v22_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v22_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_symbol)))))) (_v2_counts _v13_symbol))))) (fun (_v25_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumRec% ((fun (_v43_sectorDecision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v37_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v38_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v37_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v39_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v37_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v37_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v25_symbol)))))) = (_v2_counts _v25_symbol))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun
    (_v40_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v41_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v40_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v42_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v40_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v40_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v25_symbol)))))) = (_v2_counts _v25_symbol)) → False) : Prop)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (xmlSumElim% ((fun (_v47_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v44_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v45_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v44_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v46_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v44_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v44_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v25_symbol)))))) = (_v2_counts _v25_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v51_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v48_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v49_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v48_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v50_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v48_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v48_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v25_symbol)))))) = (_v2_counts _v25_symbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v43_sectorDecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v34_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v35_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v34_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v36_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v34_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v34_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v25_symbol)))))) (_v2_counts _v25_symbol))) ((fun (_v29_insideSector : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_wordLength (fun (_v26_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v27_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v26_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v28_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v26_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v26_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v25_symbol)))))) = (_v2_counts _v25_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v33_outsideSector : ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v30_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v31_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v30_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v32_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v30_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v30_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v25_symbol)))))) = (_v2_counts _v25_symbol)) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (XMLPrimitives.ifThenElse
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts _v3_code)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v52_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code) _v52_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (XMLPrimitives.ifThenElse
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts _v3_code)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v53_rewriteNatural
    (XMLPrimitives.ifThenElse (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts _v3_code)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl (theMidpointBinaryWordMaskIsTheExactCountTestProduct
    _v1_wordLength _v2_counts _v3_code) (xmlSumRec% ((fun (_v99_sectorDecision : (xmlCoproduct%
    (((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (((((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)))) => ((XMLPrimitives.ifThenElse (xmlSumElim% ((fun (_v100_leftCase :
    ((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => true))
    ((fun (_v101_rightCase : ((((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => false)) (_v99_sectorDecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (theMidpointBinaryWordMaskIsTheExactCountTestProduct
    _v1_wordLength _v2_counts _v3_code) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v54_insideSector :
    ((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength
    _v2_counts _v3_code) (fun (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural (theMidpointBinaryWordMaskIsTheExactCountTestProduct
    _v1_wordLength _v2_counts _v3_code))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v54_insideSector))) ((fun (_v56_outsideSector :
    ((((theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => (Or.elim (rdpc.MatrixMultiplicationExponent.FiniteData.natCompareLT
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength
    _v2_counts _v3_code)) (fun (_v57_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code))) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength
    _v2_counts _v3_code)) (_v56_outsideSector (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (theProductOfTernaryCountTestsIsAtMostOne (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v58_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v62_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v59_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v60_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v59_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v58_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v61_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v59_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v58_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v59_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v58_symbol)))))) = (_v2_counts _v58_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v66_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v63_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v64_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v63_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v58_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v65_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v63_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v58_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v63_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v58_symbol)))))) = (_v2_counts _v58_symbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_wordLength (fun (_v67_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v68_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v67_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v58_symbol)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v69_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v67_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v58_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v67_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v58_symbol)))))) (_v2_counts _v58_symbol))))) (fun (_v70_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumRec% ((fun (_v88_sectorDecision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v82_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v83_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v82_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v84_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v82_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v82_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v70_symbol)))))) = (_v2_counts _v70_symbol))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun
    (_v85_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v86_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v85_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v87_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v85_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v85_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v70_symbol)))))) = (_v2_counts _v70_symbol)) → False) : Prop)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (xmlSumElim% ((fun (_v92_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v89_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v90_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v89_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v91_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v89_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v89_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v70_symbol)))))) = (_v2_counts _v70_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v96_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v93_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v94_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v93_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v95_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v93_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v93_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v70_symbol)))))) = (_v2_counts _v70_symbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v88_sectorDecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v79_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v80_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v79_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v81_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v79_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v79_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v70_symbol)))))) (_v2_counts _v70_symbol))) ((fun (_v74_insideSector : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_wordLength (fun (_v71_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v72_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v71_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v73_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v71_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v71_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v70_symbol)))))) = (_v2_counts _v70_symbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v78_outsideSector : ((((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v75_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v76_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_code _v75_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v77_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v75_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_code _v75_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v70_symbol)))))) = (_v2_counts _v70_symbol)) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v57_positive)))) (fun (_v97_zeroBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code) (fun (_v98_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v98_rewriteNatural
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (theMidpointBinaryWordMaskIsTheExactCountTestProduct _v1_wordLength _v2_counts _v3_code) _v97_zeroBound))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec Bool
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts _v3_code) (fun (_v102_replaceCoordinate :
    Bool) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (XMLPrimitives.ifThenElse
    (theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_counts _v3_code)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (XMLPrimitives.ifThenElse _v102_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl true _v4_passingFlag)) _v9_symbol)))

theorem midpointPositionFlagsHaveTheExactNaturalCountIndicators (_v1_atPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v2_selectedSymbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) :
    ((XMLPrimitives.ifThenElse (xmlSumElim% ((fun (_v3_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol))) => true)) ((fun (_v4_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol)) → False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (xmlSumElim%
    ((fun (_v5_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v6_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_selectedSymbol))))) :=
  (xmlSumRec% ((fun (_v9_sectorDecision : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol)) → False) : Prop)))) => ((XMLPrimitives.ifThenElse (xmlSumElim% ((fun (_v10_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol))) => true)) ((fun (_v11_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol)) → False) : Prop)) => false)) (_v9_sectorDecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (xmlSumElim%
    ((fun (_v12_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v13_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v9_sectorDecision)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_selectedSymbol))) ((fun (_v7_insideSector :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol))) => rfl)) ((fun (_v8_outsideSector : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_selectedSymbol)) → False) : Prop)) => rfl)))

theorem theSelectedTriplingCodesCountTheirActualPassingEntries (_v1_codeCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_test : (rdpc.MatrixMultiplicationExponent.FiniteData.Array Bool _v1_codeCount)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v1_codeCount _v2_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_codeCount _v2_test)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_codeCount (fun (_v3_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_codeCount)) => (XMLPrimitives.ifThenElse (_v2_test _v3_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v5_test : (rdpc.MatrixMultiplicationExponent.FiniteData.Array Bool
    _v4_trialBound)), ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v4_trialBound _v5_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v4_trialBound _v5_test)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v4_trialBound (fun (_v6_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_trialBound)) => (XMLPrimitives.ifThenElse (_v5_test _v6_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun (_v7_test :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array Bool rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v8_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (XMLPrimitives.ifThenElse (_v7_test _v8_consideredCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v10_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (XMLPrimitives.ifThenElse (_v7_test _v10_consideredCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_zero (fun
    (_v11_none : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (XMLPrimitives.ifThenElse (_v7_test _v11_none) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v12_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial : (∀ (_v13_test :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array Bool _v12_previousTrialBound)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v12_previousTrialBound _v13_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound _v13_test)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v14_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse (_v13_test
    _v14_consideredCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (fun
    (_v16_test : (rdpc.MatrixMultiplicationExponent.FiniteData.Array Bool (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound))) => ((@Bool.rec (fun (_v17_flag : Bool) => (∀ (_v18_headValue : ((_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound)) = _v17_flag)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) _v16_test ((@Bool.rec (fun (_v19_flag : Bool) => (∀ (_v20_headValue : ((_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound)) = _v19_flag)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.FilteredIndices (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) _v16_test))) (fun (_v21_headValue : ((_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound)) = false)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredSkipHead _v12_previousTrialBound _v16_test _v21_headValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v22_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v22_tailIndex)))))) (fun (_v23_headValue :
    ((_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound)) = true)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredKeepHead _v12_previousTrialBound _v16_test _v23_headValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v24_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v24_tailIndex)))))) _v17_flag)
    _v18_headValue)) = (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (fun (_v25_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))) => (XMLPrimitives.ifThenElse (_v16_test
    _v25_consideredCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v26_headValue : ((_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound)) = false)) =>
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (XMLPrimitives.ifThenElse (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v27_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v28_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v28_tailIndex))) _v27_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v29_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v12_previousTrialBound (fun (_v30_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v30_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v31_tailIndex))))) _v29_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v32_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v33_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v33_tailIndex))) _v32_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v34_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v12_previousTrialBound (fun (_v35_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v35_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v36_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v36_tailIndex))))) _v34_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v37_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v38_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v38_tailIndex))) _v37_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v39_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v12_previousTrialBound (fun (_v40_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v40_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v41_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v41_tailIndex))))) _v39_rewriteNatural))
    (_v15_previousTrial (fun (_v42_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) =>
    (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v42_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v43_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v44_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v44_tailIndex))) _v43_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v45_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v46_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v46_tailIndex))) _v45_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v47_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v48_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v49_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v49_tailIndex))) _v48_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v50_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v51_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v51_tailIndex))) _v50_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v52_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v53_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v53_tailIndex))) _v52_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (XMLPrimitives.ifThenElse (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v54_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v55_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v55_tailIndex))) _v54_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (XMLPrimitives.ifThenElse (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v56_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v57_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v57_tailIndex))) _v56_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v58_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v58_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (XMLPrimitives.ifThenElse (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v59_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v60_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v60_tailIndex))) _v59_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v61_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v62_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v62_tailIndex))) _v61_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec Bool (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound)) (fun (_v63_replaceCoordinate : Bool) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (XMLPrimitives.ifThenElse
    (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v64_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v65_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v65_tailIndex))) _v64_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (XMLPrimitives.ifThenElse _v63_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v66_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v67_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v67_tailIndex))) _v66_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl false _v26_headValue)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (fun (_v68_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))) => (XMLPrimitives.ifThenElse (_v16_test
    _v68_consideredCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) (fun (_v69_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound))) => (XMLPrimitives.ifThenElse (_v16_test _v69_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v70_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v70_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (fun (_v71_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))) => (XMLPrimitives.ifThenElse (_v16_test
    _v71_consideredCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (XMLPrimitives.ifThenElse (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v72_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v73_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v73_tailIndex))) _v72_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ
    _v12_previousTrialBound (fun (_v74_code : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))) => (XMLPrimitives.ifThenElse (_v16_test
    _v74_code) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun (_v75_headValue : ((_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound)) = true)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (XMLPrimitives.ifThenElse
    (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v76_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v77_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v77_tailIndex))) _v76_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    _v12_previousTrialBound (fun (_v79_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) =>
    (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v79_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v80_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v80_tailIndex)))))) _v78_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v81_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v82_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v82_tailIndex))) _v81_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v83_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    _v12_previousTrialBound (fun (_v84_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) =>
    (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v84_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v85_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v85_tailIndex)))))) _v83_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v86_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v87_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v87_tailIndex))) _v86_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v88_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    _v12_previousTrialBound (fun (_v89_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) =>
    (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v89_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v90_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v90_tailIndex)))))) _v88_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    _v12_previousTrialBound (fun (_v91_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) =>
    (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v91_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v92_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v92_tailIndex))))) (fun (_v93_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    _v12_previousTrialBound (fun (_v94_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) =>
    (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v94_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v12_previousTrialBound (fun (_v95_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v95_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v93_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v96_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v97_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v97_tailIndex))) _v96_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v15_previousTrial (fun (_v98_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v98_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v99_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v100_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v100_tailIndex))) _v99_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v101_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v102_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v102_tailIndex))) _v101_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v103_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v103_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v104_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v105_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v105_tailIndex))) _v104_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v106_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun
    (_v107_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v107_tailIndex))) _v106_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v108_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v109_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v109_tailIndex))) _v108_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v110_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v111_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v112_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v112_tailIndex))) _v111_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v110_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v113_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun
    (_v114_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v114_tailIndex))) _v113_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v115_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun
    (_v116_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v116_tailIndex))) _v115_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v117_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun
    (_v118_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v118_tailIndex))) _v117_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v119_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v120_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v121_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v121_tailIndex))) _v120_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v119_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun
    (_v122_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) =>
    (XMLPrimitives.ifThenElse ((fun (_v123_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound))
    => (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v123_tailIndex)))
    _v122_consideredCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v124_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v125_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v125_tailIndex))) _v124_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (XMLPrimitives.ifThenElse (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v126_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v127_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v127_tailIndex))) _v126_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (XMLPrimitives.ifThenElse (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v128_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v129_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v129_tailIndex))) _v128_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v130_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v130_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add (XMLPrimitives.ifThenElse (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v131_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v132_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v132_tailIndex))) _v131_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v133_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun
    (_v134_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v134_tailIndex))) _v133_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec Bool (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound)) (fun (_v135_replaceCoordinate : Bool) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (XMLPrimitives.ifThenElse (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v136_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v137_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v137_tailIndex))) _v136_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (XMLPrimitives.ifThenElse _v135_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v12_previousTrialBound (fun (_v138_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun
    (_v139_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v139_tailIndex))) _v138_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl true _v75_headValue)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (fun (_v140_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))) => (XMLPrimitives.ifThenElse (_v16_test
    _v140_consideredCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) (fun (_v141_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound))) => (XMLPrimitives.ifThenElse (_v16_test _v141_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v142_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v142_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) (fun (_v143_consideredCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound))) => (XMLPrimitives.ifThenElse (_v16_test _v143_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (XMLPrimitives.ifThenElse (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v12_previousTrialBound (fun (_v144_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previousTrialBound)) => (XMLPrimitives.ifThenElse ((fun (_v145_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousTrialBound)) => (_v16_test
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousTrialBound _v145_tailIndex))) _v144_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ
    _v12_previousTrialBound (fun (_v146_code : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound))) => (XMLPrimitives.ifThenElse (_v16_test
    _v146_code) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (_v16_test (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v12_previousTrialBound))) rfl)))) _v1_codeCount) _v2_test)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingWordCounts

theorem pointwiseCongruenceOfNaturalSums (_v1_sumLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_leftSumValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_sumLength))
    (_v3_rightSumValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v1_sumLength)) (_v5_eachSummandAgrees : ((∀ (_v4_point : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_sumLength)),
    ((_v2_leftSumValues _v4_point) = (_v3_rightSumValues _v4_point))) : Prop)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_sumLength _v2_leftSumValues) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_sumLength _v3_rightSumValues)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_leftSumValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_trialBound)), (∀
    (_v8_rightSumValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v6_trialBound)), (∀ (_v10_eachSummandAgrees : ((∀ (_v9_point : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_trialBound)), ((_v7_leftSumValues _v9_point) = (_v8_rightSumValues _v9_point))) : Prop)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_trialBound _v7_leftSumValues) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_trialBound _v8_rightSumValues)))))) (fun (_v11_leftSumValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_rightSumValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v14_eachSummandAgrees : ((∀ (_v13_point :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    ((_v11_leftSumValues _v13_point) = (_v12_rightSumValues _v13_point))) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v11_leftSumValues) _v15_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_zero _v11_leftSumValues)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v12_rightSumValues) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v12_rightSumValues) (fun (_v16_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_rightSumValues))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_zero
    _v12_rightSumValues)))))) (fun (_v17_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v22_previousTrial : (∀ (_v18_leftSumValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_previousTrialBound)), (∀ (_v19_rightSumValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v17_previousTrialBound)), (∀ (_v21_eachSummandAgrees : ((∀ (_v20_point : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v17_previousTrialBound)), ((_v18_leftSumValues _v20_point) = (_v19_rightSumValues _v20_point))) : Prop)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound _v18_leftSumValues) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound _v19_rightSumValues)))))) => (fun
    (_v23_leftSumValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))) => (fun (_v24_rightSumValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))) => (fun (_v26_eachSummandAgrees : ((∀
    (_v25_point : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))), ((_v23_leftSumValues _v25_point) = (_v24_rightSumValues _v25_point))) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v24_rightSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v27_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v24_rightSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v27_tailIndex))))) (fun (_v28_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound) _v23_leftSumValues) _v28_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v23_leftSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v29_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_leftSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v29_tailIndex))))) (fun (_v30_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound) _v23_leftSumValues) _v30_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ
    _v17_previousTrialBound _v23_leftSumValues) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v24_rightSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v24_rightSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v31_tailIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v24_rightSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v32_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_leftSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v32_tailIndex))))) (fun (_v33_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v23_leftSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v34_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_leftSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v34_tailIndex))))) _v33_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v23_leftSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound)) (fun (_v35_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v23_leftSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v36_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_leftSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v36_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v35_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v17_previousTrialBound (fun (_v37_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) =>
    (_v23_leftSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v37_tailIndex))))))) rfl
    (_v24_rightSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound)) (_v26_eachSummandAgrees
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v24_rightSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v38_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v24_rightSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v38_tailIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound
    (fun (_v39_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_leftSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v39_tailIndex)))) (fun (_v40_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v24_rightSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v41_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_leftSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v41_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v24_rightSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) _v40_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v17_previousTrialBound (fun (_v42_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) =>
    (_v24_rightSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v42_tailIndex))))
    (_v22_previousTrial (fun (_v43_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) =>
    (_v23_leftSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v43_tailIndex))) (fun
    (_v44_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v24_rightSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v44_tailIndex))) (fun (_v45_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v26_eachSummandAgrees
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v45_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound) _v24_rightSumValues) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound) _v24_rightSumValues) (fun (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v46_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v24_rightSumValues))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v24_rightSumValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v47_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v24_rightSumValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v47_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v17_previousTrialBound _v24_rightSumValues)))))))) _v1_sumLength)
    _v2_leftSumValues _v3_rightSumValues _v5_eachSummandAgrees)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingWordCounts

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

theorem theActualPositionsInEachMidpointSectorHaveTheirExactWordCount (_v1_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength)) (_v3_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) : ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    _v1_wordLength (fun (_v4_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v5_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v4_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)))
    => true)) ((fun (_v6_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v4_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) →
    False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v4_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength (fun (_v7_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v8_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v7_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)))
    => true)) ((fun (_v9_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v7_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) →
    False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_symbol))))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v10_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v11_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v10_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v12_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v10_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v10_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_symbol))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength
    (fun (_v13_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (XMLPrimitives.ifThenElse
    ((fun (_v14_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v15_leftCase
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v14_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol))) => true)) ((fun (_v16_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v14_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v14_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)))))
    _v13_consideredCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v17_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v1_wordLength
    (fun (_v18_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v19_leftCase
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v18_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol))) => true)) ((fun (_v20_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v18_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v18_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength (fun (_v21_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v22_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v21_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol))) => true)) ((fun (_v23_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v21_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v21_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_symbol))))))) _v17_rewriteNatural)) (theSelectedTriplingCodesCountTheirActualPassingEntries _v1_wordLength (fun
    (_v24_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v25_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v24_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol))) => true)) ((fun (_v26_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v24_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v24_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_symbol)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v27_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v28_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v27_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v29_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v27_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v27_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_symbol)))))) (TriplingWordCounts.pointwiseCongruenceOfNaturalSums _v1_wordLength (fun (_v30_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (XMLPrimitives.ifThenElse ((fun (_v31_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v32_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v31_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol))) => true)) ((fun (_v33_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v31_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v31_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)))))
    _v30_position) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v34_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v35_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word
    _v34_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v36_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v34_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_word _v34_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_symbol)))))
    (fun (_v37_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) =>
    (midpointPositionFlagsHaveTheExactNaturalCountIndicators (_v2_word _v37_position) _v3_symbol))))

def theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector (_v1_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v3_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) (_v4_passingWord :
    (((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_sectorCounts) _v3_word) = true)) (_v5_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) : (PSigma
    (fun (_v6_actualPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength) (_v2_sectorCounts _v5_sector))) => (PSigma (fun
    (_v11_firstCoordinate : (∀ (_v7_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v2_sectorCounts _v5_sector))),
    (((fun (_v8_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v9_leftCase
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v8_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector))) => true)) ((fun (_v10_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v8_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v8_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)))))
    (_v6_actualPosition _v7_rank)) = true))) => (PSigma (fun (_v17_rankOfPosition : (∀ (_v12_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)), (∀ (_v16_passingFlag : (((fun (_v13_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v14_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v13_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector))) => true)) ((fun (_v15_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v13_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v13_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)))))
    _v12_position) = true)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v2_sectorCounts _v5_sector))))) => (PSigma (fun
    (_v23_firstCoordinate : (∀ (_v18_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)), (∀
    (_v22_passingFlag : (((fun (_v19_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim%
    ((fun (_v20_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v19_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)))
    => true)) ((fun (_v21_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v19_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)) →
    False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v19_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector))))) _v18_position) = true)), ((_v6_actualPosition
    (_v17_rankOfPosition _v18_position _v22_passingFlag)) = _v18_position)))) => (∀ (_v24_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v2_sectorCounts _v5_sector))), (∀ (_v28_passingFlag : (((fun
    (_v25_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v26_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v25_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector))) => true)) ((fun (_v27_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v25_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v25_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)))))
    (_v6_actualPosition _v24_rank)) = true)), ((_v17_rankOfPosition (_v6_actualPosition _v24_rank) _v28_passingFlag) =
    _v24_rank))))))))))) :=
  (aTransportedWordSectorEnumerationHasBothExactRankInverses _v1_wordLength (fun (_v29_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v30_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v29_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector))) => true)) ((fun (_v31_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v29_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v29_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)))))
    (_v2_sectorCounts _v5_sector) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v32_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v33_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v32_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v34_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v32_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v32_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v5_sector)))))) (fun (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v1_wordLength
    (fun (_v36_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v37_leftCase
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v36_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector))) => true)) ((fun (_v38_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v36_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v36_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength (fun (_v39_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v40_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v39_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector))) => true)) ((fun (_v41_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word _v39_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_word _v39_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v5_sector))))))) _v35_rewriteNatural)) (theActualPositionsInEachMidpointSectorHaveTheirExactWordCount _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_word) _v5_sector) (_v2_sectorCounts _v5_sector) (eachSelectedMidpointWordHasTheActualPrescribedBinaryCounts _v1_wordLength
    _v2_sectorCounts _v3_word _v4_passingWord _v5_sector)))

def midpointSelectedWordReadsTheActualGroupedFirstCoordinate (_v1_K : Type) (_v2_ring :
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
    (_v10_groupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v11_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))) :=
  (midpointGroupedFirstPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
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

def midpointSelectedWordReadsTheActualGroupedSecondCoordinate (_v1_K : Type) (_v2_ring :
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))) :=
  (midpointGroupedSecondPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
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

def midpointSelectedWordReadsTheActualGroupedThirdCoordinate (_v1_K : Type) (_v2_ring :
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius))) :=
  (midpointGroupedThirdPayloadReadsItsBinarySector _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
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

theorem theActualPackedTriplingWordCoefficientIsTheProductOfItsActualFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_copies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    _v4_copies)) (_v6_secondAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    _v4_copies)) (_v7_thirdAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    _v4_copies)) : ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring _v3_tensor
    _v4_copies) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v4_copies
    _v5_firstAxis _v6_secondAxis _v7_thirdAxis)) (PSigma.fst (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates
    _v1_K _v2_ring _v3_tensor _v4_copies _v5_firstAxis _v6_secondAxis _v7_thirdAxis))) (PSigma.snd (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v4_copies _v5_firstAxis _v6_secondAxis
    _v7_thirdAxis)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v4_copies (fun (_v8_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_copies)) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_tensor (_v5_firstAxis _v8_factor) (_v6_secondAxis _v8_factor) (_v7_thirdAxis _v8_factor))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v10_firstAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    _v9_trialBound)), (∀ (_v11_secondAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    _v9_trialBound)), (∀ (_v12_thirdAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    _v9_trialBound)), ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring _v3_tensor
    _v9_trialBound) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v9_trialBound
    _v10_firstAxis _v11_secondAxis _v12_thirdAxis)) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v9_trialBound _v10_firstAxis
    _v11_secondAxis _v12_thirdAxis))) (PSigma.snd (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K
    _v2_ring _v3_tensor _v9_trialBound _v10_firstAxis _v11_secondAxis _v12_thirdAxis)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v9_trialBound (fun (_v13_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_trialBound)) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_tensor (_v10_firstAxis _v13_factor) (_v11_secondAxis _v13_factor) (_v12_thirdAxis _v13_factor))))))))) (fun
    (_v14_firstAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (fun (_v15_secondAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v16_thirdAxis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v17_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring _v3_tensor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates
    _v1_K _v2_ring _v3_tensor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_firstAxis _v15_secondAxis
    _v16_thirdAxis)) (PSigma.fst (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_firstAxis _v15_secondAxis _v16_thirdAxis))) (PSigma.snd (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_firstAxis _v15_secondAxis _v16_thirdAxis))))
    _v17_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)) (fun (_v18_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v18_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v19_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v20_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v20_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v21_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v21_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) ((And.left (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v22_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v22_replaceCoordinate)) (xmlSumElim% ((fun (_v23_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v24_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v23_firstIndex))) ((fun (_v26_laterIndex : (PSigma (fun (_v25_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v25_tailOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v26_laterIndex)) (fun (_v27_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v27_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v26_laterIndex)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v26_laterIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    _v26_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v28_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v28_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumElim%
    ((fun (_v29_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v30_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v30_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v29_firstIndex))) ((fun (_v32_laterIndex : (PSigma (fun (_v31_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v31_tailOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v32_laterIndex)) (fun (_v33_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v33_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v32_laterIndex)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v32_laterIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    _v32_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v34_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) _v34_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v35_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v35_replaceCoordinate)) (xmlSumElim% ((fun (_v36_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v37_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v37_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v36_firstIndex))) ((fun (_v39_laterIndex : (PSigma (fun (_v38_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v38_tailOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v39_laterIndex)) (fun (_v40_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v40_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v39_laterIndex)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v39_laterIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    _v39_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v41_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v41_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumElim%
    ((fun (_v42_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v43_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v43_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v42_firstIndex))) ((fun (_v45_laterIndex : (PSigma (fun (_v44_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v44_tailOrdinal) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v45_laterIndex)) (fun (_v46_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v46_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v45_laterIndex)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v45_laterIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    _v45_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v47_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v14_firstAxis _v47_factor) (_v15_secondAxis
    _v47_factor) (_v16_thirdAxis _v47_factor)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v48_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v14_firstAxis _v48_factor) (_v15_secondAxis
    _v48_factor) (_v16_thirdAxis _v48_factor)))) (fun (_v49_replaceCoordinate : _v1_K) => (@Eq _v1_K _v49_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (fun (_v50_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v14_firstAxis _v50_factor) (_v15_secondAxis
    _v50_factor) (_v16_thirdAxis _v50_factor)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_zero _v1_K _v2_ring (fun (_v51_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v14_firstAxis _v51_factor) (_v15_secondAxis
    _v51_factor) (_v16_thirdAxis _v51_factor))))))))) (fun (_v52_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v57_previousTrial : (∀ (_v53_firstAxis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)) _v52_previousTrialBound)), (∀ (_v54_secondAxis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)) _v52_previousTrialBound)), (∀ (_v55_thirdAxis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)) _v52_previousTrialBound)),
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring _v3_tensor
    _v52_previousTrialBound) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    _v52_previousTrialBound _v53_firstAxis _v54_secondAxis _v55_thirdAxis)) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound _v53_firstAxis
    _v54_secondAxis _v55_thirdAxis))) (PSigma.snd (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K
    _v2_ring _v3_tensor _v52_previousTrialBound _v53_firstAxis _v54_secondAxis _v55_thirdAxis)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v52_previousTrialBound (fun (_v56_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v53_firstAxis _v56_factor) (_v54_secondAxis
    _v56_factor) (_v55_thirdAxis _v56_factor))))))))) => (fun (_v58_firstAxis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v52_previousTrialBound))) => (fun (_v59_secondAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound))) => (fun (_v60_thirdAxis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v52_previousTrialBound))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v52_previousTrialBound (fun (_v61_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor ((fun (_v62_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v62_tailIndex))) _v61_factor) ((fun
    (_v63_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v63_tailIndex))) _v61_factor) ((fun
    (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v64_tailIndex))) _v61_factor))))) (fun
    (_v65_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies
    _v1_K _v2_ring _v3_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound)) (PSigma.fst
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) _v58_firstAxis _v59_secondAxis
    _v60_thirdAxis)) (PSigma.fst (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) _v58_firstAxis _v59_secondAxis
    _v60_thirdAxis))) (PSigma.snd (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) _v58_firstAxis _v59_secondAxis
    _v60_thirdAxis)))) _v65_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v52_previousTrialBound (fun (_v66_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor ((fun (_v67_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v67_tailIndex))) _v66_factor) ((fun
    (_v68_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v68_tailIndex))) _v66_factor) ((fun
    (_v69_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v69_tailIndex))) _v66_factor))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)))) (fun (_v70_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound)) (PSigma.fst
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) _v58_firstAxis _v59_secondAxis
    _v60_thirdAxis)) (PSigma.fst (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) _v58_firstAxis _v59_secondAxis
    _v60_thirdAxis))) (PSigma.snd (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) _v58_firstAxis _v59_secondAxis
    _v60_thirdAxis)))) _v70_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring _v3_tensor
    _v52_previousTrialBound) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    _v52_previousTrialBound (fun (_v71_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) =>
    (_v58_firstAxis (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v71_tailIndex))) (fun
    (_v72_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v72_tailIndex))) (fun (_v73_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v73_tailIndex))))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v74_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v74_tailIndex))) (fun (_v75_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v75_tailIndex))) (fun (_v76_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v76_tailIndex)))))) (PSigma.snd (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v77_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v77_tailIndex))) (fun (_v78_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v78_tailIndex))) (fun (_v79_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v79_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)))) (fun (_v80_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound)) (PSigma.fst
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) _v58_firstAxis _v59_secondAxis
    _v60_thirdAxis)) (PSigma.fst (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) _v58_firstAxis _v59_secondAxis
    _v60_thirdAxis))) (PSigma.snd (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) _v58_firstAxis _v59_secondAxis
    _v60_thirdAxis)))) _v80_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductCoefficient _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v52_previousTrialBound) _v3_tensor (PSigma.fst
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v81_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v81_tailIndex))) (fun (_v82_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v82_tailIndex))) (fun (_v83_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v83_tailIndex))))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v84_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v84_tailIndex))) (fun (_v85_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v85_tailIndex))) (fun (_v86_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v86_tailIndex)))))) (PSigma.snd (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v87_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v87_tailIndex))) (fun (_v88_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v88_tailIndex))) (fun (_v89_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v89_tailIndex)))))) (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_K _v2_ring _v52_previousTrialBound (fun (_v90_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v52_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor ((fun (_v91_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v91_tailIndex))) _v90_factor) ((fun
    (_v92_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v92_tailIndex))) _v90_factor) ((fun
    (_v93_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v93_tailIndex))) _v90_factor))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring _v3_tensor _v52_previousTrialBound)
    (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v94_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v94_tailIndex))) (fun (_v95_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v95_tailIndex))) (fun (_v96_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v96_tailIndex))))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v97_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v97_tailIndex))) (fun (_v98_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v98_tailIndex))) (fun (_v99_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v99_tailIndex)))))) (PSigma.snd (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v100_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v100_tailIndex))) (fun (_v101_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v101_tailIndex))) (fun (_v102_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v102_tailIndex))))))) (fun
    (_v103_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring _v3_tensor _v52_previousTrialBound)
    (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v104_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v104_tailIndex))) (fun (_v105_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v105_tailIndex))) (fun (_v106_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v106_tailIndex))))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v107_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v107_tailIndex))) (fun (_v108_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v108_tailIndex))) (fun (_v109_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v109_tailIndex)))))) (PSigma.snd (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring _v3_tensor _v52_previousTrialBound (fun
    (_v110_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v110_tailIndex))) (fun (_v111_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v111_tailIndex))) (fun (_v112_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v112_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v103_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v52_previousTrialBound (fun (_v113_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor ((fun (_v114_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v114_tailIndex))) _v113_factor) ((fun
    (_v115_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v115_tailIndex))) _v113_factor) ((fun
    (_v116_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v116_tailIndex))) _v113_factor))))
    (_v57_previousTrial (fun (_v117_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) =>
    (_v58_firstAxis (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v117_tailIndex))) (fun
    (_v118_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v118_tailIndex))) (fun (_v119_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v119_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_tensor (_v58_firstAxis (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound))
    (_v59_secondAxis (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v52_previousTrialBound (fun (_v120_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor ((fun (_v121_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v121_tailIndex))) _v120_factor) ((fun
    (_v122_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v122_tailIndex))) _v120_factor) ((fun
    (_v123_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v123_tailIndex))) _v120_factor)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_K _v2_ring _v52_previousTrialBound (fun (_v124_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v52_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor ((fun (_v125_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v125_tailIndex))) _v124_factor) ((fun
    (_v126_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v126_tailIndex))) _v124_factor) ((fun
    (_v127_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v127_tailIndex))) _v124_factor))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v52_previousTrialBound) (fun (_v128_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis _v128_factor) (_v59_secondAxis
    _v128_factor) (_v60_thirdAxis _v128_factor)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) (fun (_v129_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v52_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    _v129_factor) (_v59_secondAxis _v129_factor) (_v60_thirdAxis _v129_factor)))) (fun (_v130_replaceCoordinate : _v1_K) => (@Eq
    _v1_K _v130_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v52_previousTrialBound) (fun (_v131_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v52_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    _v131_factor) (_v59_secondAxis _v131_factor) (_v60_thirdAxis _v131_factor)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_tensor (_v58_firstAxis (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound))
    (_v59_secondAxis (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)) (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v52_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v52_previousTrialBound (fun (_v132_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor ((fun (_v133_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v58_firstAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v133_tailIndex))) _v132_factor) ((fun
    (_v134_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v59_secondAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v134_tailIndex))) _v132_factor) ((fun
    (_v135_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v52_previousTrialBound)) => (_v60_thirdAxis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v52_previousTrialBound _v135_tailIndex))) _v132_factor)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_succ _v1_K _v2_ring _v52_previousTrialBound (fun (_v136_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v52_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor (_v58_firstAxis
    _v136_factor) (_v59_secondAxis _v136_factor) (_v60_thirdAxis _v136_factor))))))))))) _v4_copies) _v5_firstAxis _v6_secondAxis
    _v7_thirdAxis)

theorem passingTheMidpointPositionTestRecoversItsExactSymbol (_v1_atPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v2_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v5_passes : ((xmlSumElim% ((fun (_v3_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol)))
    => true)) ((fun (_v4_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol)) →
    False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol))))
    = true)) : (_v1_atPosition = _v2_symbol) :=
  ((xmlSumRec% ((fun (_v12_sectorDecision : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol)) →
    False) : Prop)))) => ((((xmlSumElim% ((fun (_v13_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol)))
    => true)) ((fun (_v14_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol)) →
    False) : Prop)) => false)) (_v12_sectorDecision)) = true) → (_v1_atPosition = _v2_symbol)) : Prop)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol))) ((fun (_v6_insideSector :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol)))
    => (fun (_v7_passes : (true = true)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition _v2_symbol _v6_insideSector)))) ((fun
    (_v8_outsideSector : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_symbol)) →
    False) : Prop)) => (fun (_v9_passes : (false = true)) => (@False.elim (_v1_atPosition = _v2_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v10_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    Bool false (fun (_v11_replaceCoordinate : Bool) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (XMLPrimitives.ifThenElse _v11_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl true
    _v9_passes)))))))) _v5_passes)

theorem eachMidpointRankReconstructsItsExactWordPositionClassification (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v5_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength))) (_v6_passingWord :
    (((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v3_wordLength _v4_sectorCounts) _v5_word) = true)) (_v7_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v8_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v7_sector))) : (((fun (_v10_typedProof : (PSigma (fun
    (_v9_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v9_sector))))) => _v10_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v7_sector)) _v8_rank)) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank)))))) ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank) (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v7_sector)) _v8_rank)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank)) rfl)))) = ((fun (_v12_typedProof : (PSigma (fun (_v11_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v11_sector))))) => _v12_typedProof) (PSigma.mk _v7_sector
    _v8_rank))) :=
  ((@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_sector
    (fun (_v13_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v16_passes : ((xmlSumElim% ((fun (_v14_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v7_sector)) _v8_rank))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_replaceCoordinate))) => true)) ((fun (_v15_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v7_sector)) _v8_rank))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_replaceCoordinate)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_replaceCoordinate)))) = true)), (((fun (_v18_typedProof : (PSigma
    (fun (_v17_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v17_sector))))) => _v18_typedProof) (PSigma.mk
    _v13_replaceCoordinate ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v13_replaceCoordinate)))) ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector
    _v3_wordLength _v4_sectorCounts _v5_word _v6_passingWord _v7_sector)) _v8_rank) _v16_passes))) = ((fun (_v20_typedProof :
    (PSigma (fun (_v19_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v19_sector))))) => _v20_typedProof) (PSigma.mk _v7_sector _v8_rank))))) (fun (_v23_passes : ((xmlSumElim%
    ((fun (_v21_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_sector))) => true)) ((fun (_v22_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v7_sector)) _v8_rank))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_sector)))) = true)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v7_sector)) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)))) ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector
    _v3_wordLength _v4_sectorCounts _v5_word _v6_passingWord _v7_sector)) _v8_rank) _v23_passes) (fun (_v24_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v7_sector))) => (((fun (_v26_typedProof : (PSigma (fun
    (_v25_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v25_sector))))) => _v26_typedProof) (PSigma.mk _v7_sector
    ((PSigma.fst (PSigma.snd (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord _v7_sector)))) ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank) _v23_passes))) = ((fun (_v28_typedProof : (PSigma (fun (_v27_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v27_sector))))) => _v28_typedProof) (PSigma.mk _v7_sector
    _v24_replaceCoordinate)))) rfl _v8_rank ((PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector))))) _v8_rank _v23_passes))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank)) (fun (_v29_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v29_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v7_sector)) _v8_rank)))) rfl _v7_sector (passingTheMidpointPositionTestRecoversItsExactSymbol
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v7_sector)) _v8_rank)) _v7_sector ((PSigma.fst (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector))) _v8_rank)))) (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v7_sector)) _v8_rank)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v7_sector)) _v8_rank)) rfl))

def triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_dimension :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimension)) (_v5_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) (_v6_value : _v1_K) : _v1_K :=
  (xmlSumElim% ((fun (_v7_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_dimension _v4_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_dimension _v5_second))) => _v6_value)) ((fun (_v8_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_dimension _v4_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_dimension _v5_second)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_dimension _v4_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_dimension _v5_second))))

theorem theMidpointWordRanksPreserveTheActualProductAcrossTwoSectors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v5_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength))) (_v6_passingWord :
    (((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v3_wordLength _v4_sectorCounts) _v5_word) = true))
    (_v7_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v3_wordLength)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength _v7_coefficients) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v8_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v8_sector) (fun (_v9_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v8_sector))) => (_v7_coefficients ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v8_sector)) _v9_rank))))))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v10_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (_v4_sectorCounts _v10_sector) (fun (_v11_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    _v10_sector))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength (fun (_v12_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v10_sector)) _v11_rank) _v12_position (_v7_coefficients _v12_position)))))))) (fun (_v13_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength _v7_coefficients)
    _v13_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v14_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring _v3_wordLength (fun (_v15_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v14_sector) (fun (_v16_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v14_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v14_sector)) _v16_rank) _v15_position (_v7_coefficients _v15_position)))))))) (fun (_v17_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength _v7_coefficients)
    _v17_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength
    (fun (_v18_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v19_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v19_sector) (fun (_v20_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v19_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v19_sector)) _v20_rank) _v18_position (_v7_coefficients _v18_position)))))))) (fun (_v21_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength _v7_coefficients)
    _v21_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength
    (fun (_v22_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v23_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v23_sector) (fun (_v24_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v23_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v23_sector)) _v24_rank) _v22_position (_v7_coefficients _v22_position)))))))) (fun (_v25_replaceCoordinate :
    _v1_K) => (@Eq _v1_K _v25_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    _v3_wordLength (fun (_v26_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v27_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v27_sector) (fun (_v28_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v27_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v27_sector)) _v28_rank) _v26_position (_v7_coefficients _v26_position)))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength _v7_coefficients)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_K _v2_ring _v3_wordLength (fun (_v29_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v30_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (_v4_sectorCounts _v30_sector) (fun (_v31_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    _v30_sector))) => (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v30_sector)) _v31_rank) _v29_position (_v7_coefficients _v29_position))))))) _v7_coefficients (fun
    (_v32_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => (@Eq.ndrec _v1_K
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl))) _v32_position (_v7_coefficients _v32_position)) (fun (_v33_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v34_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (_v4_sectorCounts _v34_sector) (fun (_v35_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    _v34_sector))) => (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v34_sector)) _v35_rank) _v32_position (_v7_coefficients _v32_position)))))) _v33_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position)) (fun (_v36_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position)))) => (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v36_rank) _v32_position
    (_v7_coefficients _v32_position)))) (fun (_v37_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v38_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v38_sector) (fun (_v39_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v38_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v38_sector)) _v39_rank) _v32_position (_v7_coefficients _v32_position)))))) _v37_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_single _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position) (fun (_v40_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v40_sector) (fun (_v41_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v40_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v40_sector)) _v41_rank) _v32_position (_v7_coefficients _v32_position))))) (fun (_v42_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v43_differentSector : (((_v42_sector = (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)) → False) : Prop)) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v42_sector) (fun
    (_v44_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v42_sector))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (fun (_v45_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v42_sector) (fun (_v46_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v42_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v46_rank) _v32_position (_v7_coefficients _v32_position)))) _v45_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_K _v2_ring (_v4_sectorCounts _v42_sector) (fun (_v47_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v42_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v47_rank) _v32_position (_v7_coefficients _v32_position))) (fun (_v48_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v42_sector))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v49_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v42_sector))) => (xmlSumRec% ((fun (_v56_sectorDecision :
    (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v32_position))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v32_position)) → False) : Prop)))) => ((xmlSumElim% ((fun (_v57_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v32_position))) => (_v7_coefficients _v32_position))) ((fun (_v58_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v32_position)) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    (_v56_sectorDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord _v42_sector)) _v49_rank)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength _v32_position))) ((fun (_v50_insideSector : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord _v42_sector)) _v49_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength _v32_position))) => (@False.elim ((_v7_coefficients _v32_position) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) ((fun (_v51_samePosition : (((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank) = _v32_position)) => (_v43_differentSector (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v42_sector)) _v49_rank)) (fun (_v52_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v42_sector
    _v52_replaceCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)) (fun (_v53_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v53_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v42_sector)) _v49_rank)))) rfl _v42_sector (passingTheMidpointPositionTestRecoversItsExactSymbol
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v42_sector)) _v49_rank)) _v42_sector ((PSigma.fst (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector))) _v49_rank))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength) ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank) (fun (_v54_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_wordLength)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v54_replaceCoordinate))) rfl _v32_position
    _v51_samePosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank) _v32_position _v50_insideSector))))) ((fun (_v55_outsideSector :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v32_position)) → False) : Prop)) => rfl))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_const_one _v1_K _v2_ring (_v4_sectorCounts _v42_sector))))))
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl))) _v32_position (_v7_coefficients _v32_position))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_single _v1_K _v2_ring (_v4_sectorCounts
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position)) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)) (fun (_v59_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position)))) => (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v59_rank) _v32_position
    (_v7_coefficients _v32_position))) (fun (_v60_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position)))) => (fun (_v61_otherRank : (((_v60_rank = ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl))) → False) : Prop)) => (xmlSumRec% ((fun (_v73_sectorDecision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position)) → False) : Prop)))) => ((xmlSumElim%
    ((fun (_v74_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position))) => (_v7_coefficients _v32_position)))
    ((fun (_v75_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (_v73_sectorDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position))) ((fun (_v62_insideSector :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position))) => (@False.elim ((_v7_coefficients
    _v32_position) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) ((fun (_v63_samePosition :
    (((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank) = _v32_position))
    => (_v61_otherRank (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position))) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)) (fun (_v64_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position))) _v64_replaceCoordinate ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))) rfl _v60_rank ((@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank) (fun
    (_v65_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => (∀ (_v68_passes :
    ((xmlSumElim% ((fun (_v66_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v65_replaceCoordinate)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position)))) => true)) ((fun (_v67_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v65_replaceCoordinate)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position))) → False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v65_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) = true)), (((PSigma.fst
    (PSigma.snd (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v65_replaceCoordinate
    _v68_passes) = _v60_rank))) (fun (_v71_passes : ((xmlSumElim% ((fun (_v69_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position)))) => true)) ((fun (_v70_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position))) → False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position))))) = true)) => ((PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)))))) _v60_rank _v71_passes))
    _v32_position _v63_samePosition) (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position) rfl)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank) _v32_position
    _v62_insideSector))))) ((fun (_v72_outsideSector : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) _v60_rank)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position)) → False) : Prop)) => rfl)))))))
    (_v7_coefficients _v32_position) (xmlSumRec% ((fun (_v79_sectorDecision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position)) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v80_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position))) =>
    (_v7_coefficients _v32_position))) ((fun (_v81_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position)) →
    False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (_v79_sectorDecision)) =
    (_v7_coefficients _v32_position)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position))) ((fun
    (_v76_insideSector : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position))) =>
    rfl)) ((fun (_v77_outsideSector : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength _v32_position)) →
    False) : Prop)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) = (_v7_coefficients
    _v32_position)) (_v77_outsideSector (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength) ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl))) (fun (_v78_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_wordLength)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v78_replaceCoordinate))) rfl _v32_position ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)))))) _v32_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v32_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v32_position) rfl)))))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v82_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring _v3_wordLength (fun (_v83_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v82_sector) (fun (_v84_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v82_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v82_sector)) _v84_rank) _v83_position (_v7_coefficients _v83_position))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_swap _v1_K _v2_ring _v3_wordLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v85_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => (fun (_v86_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v86_sector) (fun (_v87_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v86_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v86_sector)) _v87_rank) _v85_position (_v7_coefficients _v85_position))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v88_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v88_sector) (fun (_v89_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v88_sector))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength (fun (_v90_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v88_sector)) _v89_rank) _v90_position (_v7_coefficients _v90_position))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v91_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring _v3_wordLength (fun (_v92_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v91_sector) (fun (_v93_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v91_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v91_sector)) _v93_rank) _v92_position (_v7_coefficients _v92_position))))))) (fun (_v94_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v94_sector) (fun (_v95_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v94_sector))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength (fun (_v96_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v94_sector)) _v95_rank) _v96_position (_v7_coefficients _v96_position))))))) (fun (_v97_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_swap _v1_K _v2_ring _v3_wordLength (_v4_sectorCounts _v97_sector) (fun
    (_v98_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => (fun (_v99_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v97_sector))) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v97_sector)) _v99_rank) _v98_position (_v7_coefficients _v98_position))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v100_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v100_sector) (fun (_v101_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v100_sector))) => (_v7_coefficients ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v100_sector)) _v101_rank)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v102_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (_v4_sectorCounts _v102_sector) (fun (_v103_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v102_sector))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength (fun
    (_v104_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v102_sector)) _v103_rank) _v104_position (_v7_coefficients _v104_position))))))) (fun (_v105_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v105_sector) (fun (_v106_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v105_sector))) => (_v7_coefficients ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v105_sector)) _v106_rank))))) (fun (_v107_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_K
    _v2_ring (_v4_sectorCounts _v107_sector) (fun (_v108_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v107_sector))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength (fun
    (_v109_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v108_rank) _v109_position (_v7_coefficients _v109_position))))) (fun (_v110_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v107_sector))) => (_v7_coefficients ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v110_rank))) (fun (_v111_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v107_sector))) => (@Eq.ndrec _v1_K (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K
    _v2_ring _v3_wordLength ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord _v107_sector)) _v111_rank) ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank) (_v7_coefficients ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank))) (fun (_v112_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength (fun (_v113_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank) _v113_position (_v7_coefficients _v113_position)))) _v112_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_single _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank) (fun (_v114_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_wordLength)) => (triplingProductReindexingSelectsOneFactorAndUsesUnitsElsewhere _v1_K _v2_ring _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank) _v114_position (_v7_coefficients _v114_position))) (fun (_v115_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => (fun (_v116_otherPosition : (((_v115_position =
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) → False) : Prop)) => (xmlSumRec% ((fun (_v121_sectorDecision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v115_position))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v115_position)) → False) : Prop)))) => ((xmlSumElim% ((fun (_v122_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v115_position))) => (_v7_coefficients _v115_position))) ((fun (_v123_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v115_position)) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    (_v121_sectorDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord _v107_sector)) _v111_rank)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength _v115_position))) ((fun (_v117_insideSector : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength _v115_position))) => (@False.elim ((_v7_coefficients _v115_position) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) ((fun (_v118_samePosition : (((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank) = _v115_position)) => (_v116_otherPosition (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength) ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank) (fun (_v119_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_wordLength)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength) _v119_replaceCoordinate
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank))) rfl _v115_position _v118_samePosition)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank) _v115_position _v117_insideSector))))) ((fun (_v120_outsideSector :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    _v115_position)) → False) : Prop)) => rfl)))))) (_v7_coefficients ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) (xmlSumRec% ((fun (_v127_sectorDecision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v128_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)))) => (_v7_coefficients ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)))) ((fun (_v129_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank))) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) (_v127_sectorDecision)) = (_v7_coefficients ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)))) ((fun (_v124_insideSector :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)))) => rfl)) ((fun (_v125_outsideSector :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_wordLength
    ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank))) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) = (_v7_coefficients ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank))) (_v125_outsideSector (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_wordLength) ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord _v107_sector)) _v111_rank) (fun (_v126_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength
    _v4_sectorCounts _v5_word _v6_passingWord _v107_sector)) _v111_rank)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_wordLength _v126_replaceCoordinate))) rfl ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v107_sector)) _v111_rank) rfl))))))))))))

theorem theMidpointSectorClassificationReadsTheExactProductOfGroupedFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v5_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength))) (_v6_passingWord :
    (((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v3_wordLength _v4_sectorCounts) _v5_word) = true))
    (_v9_onGroupedFactor : (∀ (_v8_classifiedPosition : (PSigma (fun (_v7_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v7_sector))))), _v1_K)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength (fun (_v10_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => (_v9_onGroupedFactor ((fun (_v12_typedProof : (PSigma
    (fun (_v11_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v11_sector))))) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v10_position) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v10_position))))) _v10_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v10_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v10_position) rfl))))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v13_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (_v4_sectorCounts _v13_sector) (fun (_v14_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    _v13_sector))) => (_v9_onGroupedFactor ((fun (_v16_typedProof : (PSigma (fun (_v15_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v15_sector))))) => _v16_typedProof) (PSigma.mk
    _v13_sector _v14_rank)))))))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v17_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (_v4_sectorCounts _v17_sector) (fun (_v18_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    _v17_sector))) => ((fun (_v19_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (_v9_onGroupedFactor ((fun (_v21_typedProof : (PSigma (fun (_v20_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v20_sector))))) => _v21_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v19_position) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v19_position))))) _v19_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v19_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v19_position) rfl)))))) ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector
    _v3_wordLength _v4_sectorCounts _v5_word _v6_passingWord _v17_sector)) _v18_rank)))))) (fun (_v22_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v3_wordLength (fun (_v23_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => (_v9_onGroupedFactor ((fun (_v25_typedProof : (PSigma
    (fun (_v24_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v24_sector))))) => _v25_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v23_position) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v23_position))))) _v23_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v23_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v23_position) rfl))))))) _v22_replaceCoordinate)) (theMidpointWordRanksPreserveTheActualProductAcrossTwoSectors
    _v1_K _v2_ring _v3_wordLength _v4_sectorCounts _v5_word _v6_passingWord (fun (_v26_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) => (_v9_onGroupedFactor ((fun (_v28_typedProof : (PSigma
    (fun (_v27_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v27_sector))))) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v26_position) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v26_position))))) _v26_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v26_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v26_position) rfl))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v29_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (_v4_sectorCounts _v29_sector) (fun (_v30_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    _v29_sector))) => (_v9_onGroupedFactor ((fun (_v32_typedProof : (PSigma (fun (_v31_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v31_sector))))) => _v32_typedProof) (PSigma.mk
    _v29_sector _v30_rank))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v33_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (_v4_sectorCounts _v33_sector) (fun (_v34_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts
    _v33_sector))) => ((fun (_v35_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_wordLength)) =>
    (_v9_onGroupedFactor ((fun (_v37_typedProof : (PSigma (fun (_v36_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v36_sector))))) => _v37_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v35_position) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v35_position))))) _v35_position
    (anExactSymbolEqualityPassesTheMidpointPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word _v35_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word _v35_position) rfl)))))) ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector
    _v3_wordLength _v4_sectorCounts _v5_word _v6_passingWord _v33_sector)) _v34_rank))))) (fun (_v38_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v4_sectorCounts _v38_sector) (fun (_v39_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v38_sector))) => (_v9_onGroupedFactor ((fun
    (_v41_typedProof : (PSigma (fun (_v40_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v40_sector))))) => _v41_typedProof) (PSigma.mk _v38_sector _v39_rank)))))) (fun (_v42_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_K _v2_ring (_v4_sectorCounts _v42_sector) (fun (_v43_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v42_sector))) => (_v9_onGroupedFactor ((fun
    (_v45_typedProof : (PSigma (fun (_v44_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v44_sector))))) => _v45_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v42_sector)) _v43_rank)) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v43_rank)))))) ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v43_rank) (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v42_sector)) _v43_rank)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v43_rank)) rfl)))))) (fun (_v46_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v42_sector))) => (_v9_onGroupedFactor ((fun (_v48_typedProof : (PSigma (fun (_v47_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v47_sector))))) => _v48_typedProof) (PSigma.mk
    _v42_sector _v46_rank)))) (fun (_v49_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v42_sector)))
    => (@Eq.ndrec (PSigma (fun (_v50_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v50_sector)))) ((fun (_v52_typedProof : (PSigma (fun (_v51_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v51_sector))))) => _v52_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v42_sector)) _v49_rank)) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)))))) ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank) (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v42_sector)) _v49_rank)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)) rfl)))) (fun (_v54_replaceCoordinate : (PSigma (fun (_v53_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v4_sectorCounts _v53_sector))))) => ((_v9_onGroupedFactor ((fun
    (_v56_typedProof : (PSigma (fun (_v55_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v55_sector))))) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v42_sector)) _v49_rank)) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)))))) ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank) (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength
    _v5_word ((PSigma.fst (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts
    _v5_word _v6_passingWord _v42_sector)) _v49_rank)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_wordLength _v5_word ((PSigma.fst
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector)) _v49_rank)) rfl))))) = (_v9_onGroupedFactor _v54_replaceCoordinate))) rfl ((fun (_v58_typedProof
    : (PSigma (fun (_v57_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v4_sectorCounts _v57_sector))))) => _v58_typedProof) (PSigma.mk _v42_sector _v49_rank))
    (eachMidpointRankReconstructsItsExactWordPositionClassification _v1_K _v2_ring _v3_wordLength _v4_sectorCounts _v5_word
    _v6_passingWord _v42_sector _v49_rank)))))))

theorem eachSelectedMidpointWordHasTheExactProductOfItsTwoGroupedBlocks (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_binaryCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v8_wordCode
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength))) (_v9_passes :
    (((theMidpointBinaryWordSelectionUsesItsExecutableCountTest _v6_wordLength _v7_binaryCounts) _v8_wordCode) = true))
    (_v10_firstPayload : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v11_secondPayload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v12_thirdPayload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) : ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedCopies _v1_K _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius) _v6_wordLength) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K
    _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength (fun (_v13_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v13_position)) (fun (_v14_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v14_position)) (fun (_v15_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v15_position)))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K
    _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius) _v6_wordLength (fun (_v16_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v16_position)) (fun (_v17_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v17_position)) (fun (_v18_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v18_position))))) (PSigma.snd
    (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength (fun (_v19_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v19_position)) (fun (_v20_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v20_position)) (fun (_v21_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v21_position)))))) =
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v10_firstPayload _v11_secondPayload _v12_thirdPayload)) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v22_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K
    _v2_ring (_v7_binaryCounts _v22_sector) (fun (_v23_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts
    _v22_sector))) => ((xmlSumElim% ((fun (_v24_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v22_sector))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v25_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v26_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v25_replaceCoordinate))), _v1_K)) (fun
    (_v27_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v27_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v27_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v27_shortFactorRank))) _v22_sector _v24_firstIndex))) ((fun (_v29_laterIndex : (PSigma (fun
    (_v28_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v28_tailOrdinal) = _v22_sector)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v29_laterIndex)) (fun (_v30_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v31_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts _v30_replaceCoordinate))), _v1_K)) (xmlSumElim% ((fun (_v32_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v29_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v33_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v34_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v33_replaceCoordinate)))), _v1_K)) (fun (_v35_longFactorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v35_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v35_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v35_longFactorRank))) (PSigma.fst _v29_laterIndex) _v32_firstIndex))) ((fun (_v37_laterIndex : (PSigma
    (fun (_v36_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v36_tailOrdinal) = (PSigma.fst _v29_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v37_laterIndex)) (fun (_v38_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v39_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v38_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v40_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v37_laterIndex)))))), _v1_K) (PSigma.fst _v37_laterIndex)) (PSigma.fst _v29_laterIndex) (PSigma.snd _v37_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v29_laterIndex)))) _v22_sector (PSigma.snd _v29_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v22_sector))) _v23_rank))))) (fun (_v41_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength (fun (_v42_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v42_position)) (fun (_v43_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v43_position)) (fun (_v44_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v44_position)))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K
    _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius) _v6_wordLength (fun (_v45_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v45_position)) (fun (_v46_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v46_position)) (fun (_v47_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v47_position))))) (PSigma.snd
    (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength (fun (_v48_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v48_position)) (fun (_v49_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v49_position)) (fun (_v50_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v50_position))))))
    _v41_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v6_wordLength
    (fun (_v51_factorPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => ((fun (_v53_sectorAndRank :
    (PSigma (fun (_v52_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts _v52_sector))))) => ((xmlSumElim% ((fun (_v54_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst _v53_sectorAndRank))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v55_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v56_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v55_replaceCoordinate))), _v1_K)) (fun
    (_v57_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v57_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v57_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v57_shortFactorRank))) (PSigma.fst _v53_sectorAndRank) _v54_firstIndex))) ((fun (_v59_laterIndex :
    (PSigma (fun (_v58_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v58_tailOrdinal) = (PSigma.fst _v53_sectorAndRank))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v59_laterIndex)) (fun (_v60_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v61_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v60_replaceCoordinate))), _v1_K))
    (xmlSumElim% ((fun (_v62_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v59_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v63_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v64_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v63_replaceCoordinate)))), _v1_K)) (fun (_v65_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v65_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v65_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v65_longFactorRank))) (PSigma.fst _v59_laterIndex) _v62_firstIndex))) ((fun (_v67_laterIndex : (PSigma
    (fun (_v66_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v66_tailOrdinal) = (PSigma.fst _v59_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v67_laterIndex)) (fun (_v68_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v69_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v68_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v70_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v67_laterIndex)))))), _v1_K) (PSigma.fst _v67_laterIndex)) (PSigma.fst _v59_laterIndex) (PSigma.snd _v67_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v59_laterIndex)))) (PSigma.fst _v53_sectorAndRank) (PSigma.snd _v59_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v53_sectorAndRank)))) (PSigma.snd _v53_sectorAndRank)))
    ((fun (_v72_typedProof : (PSigma (fun (_v71_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts _v71_sector))))) => _v72_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v51_factorPosition) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v51_factorPosition))))) _v51_factorPosition (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v51_factorPosition) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_wordCode _v51_factorPosition) rfl))))))) (fun
    (_v73_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies
    _v1_K _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius) _v6_wordLength) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength (fun (_v74_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v74_position)) (fun (_v75_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v75_position)) (fun (_v76_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v76_position)))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K
    _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius) _v6_wordLength (fun (_v77_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v77_position)) (fun (_v78_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v78_position)) (fun (_v79_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v79_position))))) (PSigma.snd
    (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength (fun (_v80_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v80_position)) (fun (_v81_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v81_position)) (fun (_v82_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v82_position))))))
    _v73_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v6_wordLength
    (fun (_v83_factorPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius) ((fun (_v84_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v84_position)) _v83_factorPosition)
    ((fun (_v85_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v85_position)) _v83_factorPosition)
    ((fun (_v86_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v86_position)) _v83_factorPosition))))
    (fun (_v87_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedCopies _v1_K _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor _v5_radius) _v6_wordLength) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K
    _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength (fun (_v88_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v88_position)) (fun (_v89_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v89_position)) (fun (_v90_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v90_position)))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (MidpointBasis.midpointTwoSectorConstantTensor _v1_K
    _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius) _v6_wordLength (fun (_v91_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v91_position)) (fun (_v92_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v92_position)) (fun (_v93_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v93_position))))) (PSigma.snd
    (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength (fun (_v94_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v94_position)) (fun (_v95_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v95_position)) (fun (_v96_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v96_position))))))
    _v87_replaceCoordinate)) (theActualPackedTriplingWordCoefficientIsTheProductOfItsActualFactors _v1_K _v2_ring
    (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    _v6_wordLength (fun (_v97_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v97_position)) (fun (_v98_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v98_position)) (fun (_v99_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v99_position)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring _v6_wordLength (fun (_v100_factorPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => ((fun (_v102_sectorAndRank : (PSigma (fun (_v101_sector
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v101_sector))))) => ((xmlSumElim% ((fun (_v103_firstIndex
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst _v102_sectorAndRank))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v104_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v105_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v104_replaceCoordinate))), _v1_K)) (fun
    (_v106_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v106_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v106_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v106_shortFactorRank))) (PSigma.fst _v102_sectorAndRank) _v103_firstIndex))) ((fun (_v108_laterIndex :
    (PSigma (fun (_v107_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v107_tailOrdinal) = (PSigma.fst _v102_sectorAndRank))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v108_laterIndex)) (fun (_v109_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v110_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v109_replaceCoordinate))), _v1_K))
    (xmlSumElim% ((fun (_v111_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v108_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v112_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v113_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v112_replaceCoordinate)))), _v1_K)) (fun (_v114_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v114_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v114_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v114_longFactorRank))) (PSigma.fst _v108_laterIndex) _v111_firstIndex))) ((fun (_v116_laterIndex :
    (PSigma (fun (_v115_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v115_tailOrdinal) = (PSigma.fst _v108_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v116_laterIndex)) (fun (_v117_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v118_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v117_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v119_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v116_laterIndex)))))), _v1_K) (PSigma.fst _v116_laterIndex)) (PSigma.fst _v108_laterIndex) (PSigma.snd _v116_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v108_laterIndex)))) (PSigma.fst _v102_sectorAndRank) (PSigma.snd _v108_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v102_sectorAndRank)))) (PSigma.snd _v102_sectorAndRank)))
    ((fun (_v121_typedProof : (PSigma (fun (_v120_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts _v120_sector))))) => _v121_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v100_factorPosition) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v100_factorPosition))))) _v100_factorPosition (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v100_factorPosition) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_wordCode _v100_factorPosition) rfl)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_K _v2_ring _v6_wordLength (fun (_v122_factorPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (MidpointBasis.midpointTwoSectorConstantTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius)
    ((fun (_v123_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v10_firstPayload _v123_position)) _v122_factorPosition)
    ((fun (_v124_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v11_secondPayload _v124_position)) _v122_factorPosition)
    ((fun (_v125_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointSelectedWordReadsTheActualGroupedThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes _v12_thirdPayload _v125_position)) _v122_factorPosition)))
    (fun (_v126_factorPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => ((fun (_v128_sectorAndRank
    : (PSigma (fun (_v127_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts _v127_sector))))) => ((xmlSumElim% ((fun (_v129_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst _v128_sectorAndRank))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v130_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v131_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v130_replaceCoordinate))), _v1_K)) (fun
    (_v132_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v132_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v132_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v132_shortFactorRank))) (PSigma.fst _v128_sectorAndRank) _v129_firstIndex))) ((fun (_v134_laterIndex :
    (PSigma (fun (_v133_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v133_tailOrdinal) = (PSigma.fst _v128_sectorAndRank))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v134_laterIndex)) (fun (_v135_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v136_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v135_replaceCoordinate))), _v1_K))
    (xmlSumElim% ((fun (_v137_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v134_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v138_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v139_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v138_replaceCoordinate)))), _v1_K)) (fun (_v140_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v140_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v140_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v140_longFactorRank))) (PSigma.fst _v134_laterIndex) _v137_firstIndex))) ((fun (_v142_laterIndex :
    (PSigma (fun (_v141_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v141_tailOrdinal) = (PSigma.fst _v134_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v142_laterIndex)) (fun (_v143_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v144_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v143_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v145_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v142_laterIndex)))))), _v1_K) (PSigma.fst _v142_laterIndex)) (PSigma.fst _v134_laterIndex) (PSigma.snd _v142_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v134_laterIndex)))) (PSigma.fst _v128_sectorAndRank) (PSigma.snd _v134_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v128_sectorAndRank)))) (PSigma.snd _v128_sectorAndRank)))
    ((fun (_v147_typedProof : (PSigma (fun (_v146_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts _v146_sector))))) => _v147_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v126_factorPosition) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v126_factorPosition))))) _v126_factorPosition (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v126_factorPosition) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_wordCode _v126_factorPosition) rfl)))))) (fun
    (_v148_factorPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    (midpointPackedSectorFactorIsTheActualEarlierConvolution _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v7_binaryCounts _v10_firstPayload _v11_secondPayload _v12_thirdPayload
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v148_factorPosition) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedMidpointWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_binaryCounts _v8_wordCode _v9_passes
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v148_factorPosition))))) _v148_factorPosition (anExactSymbolEqualityPassesTheMidpointPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength
    _v8_wordCode _v148_factorPosition) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_wordLength _v8_wordCode _v148_factorPosition) rfl))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v149_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v7_binaryCounts _v149_sector) (fun (_v150_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v149_sector))) => ((xmlSumElim% ((fun (_v151_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v149_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v152_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v153_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v152_replaceCoordinate))), _v1_K)) (fun
    (_v154_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v154_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v154_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v154_shortFactorRank))) _v149_sector _v151_firstIndex))) ((fun (_v156_laterIndex : (PSigma (fun
    (_v155_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v155_tailOrdinal) = _v149_sector)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v156_laterIndex)) (fun (_v157_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v158_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v157_replaceCoordinate))), _v1_K)) (xmlSumElim% ((fun
    (_v159_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v156_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v160_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v161_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v160_replaceCoordinate)))), _v1_K)) (fun (_v162_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v162_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v162_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v162_longFactorRank))) (PSigma.fst _v156_laterIndex) _v159_firstIndex))) ((fun (_v164_laterIndex :
    (PSigma (fun (_v163_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v163_tailOrdinal) = (PSigma.fst _v156_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v164_laterIndex)) (fun (_v165_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v166_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v165_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v167_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v164_laterIndex)))))), _v1_K) (PSigma.fst _v164_laterIndex)) (PSigma.fst _v156_laterIndex) (PSigma.snd _v164_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v156_laterIndex)))) _v149_sector (PSigma.snd _v156_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v149_sector))) _v150_rank)))))
    (theMidpointSectorClassificationReadsTheExactProductOfGroupedFactors _v1_K _v2_ring _v6_wordLength _v7_binaryCounts
    _v8_wordCode _v9_passes (fun (_v169_sectorAndRank : (PSigma (fun (_v168_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v168_sector))))) => ((xmlSumElim% ((fun (_v170_firstIndex
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst _v169_sectorAndRank))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v171_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v172_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v171_replaceCoordinate))), _v1_K)) (fun
    (_v173_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v173_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v173_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v173_shortFactorRank))) (PSigma.fst _v169_sectorAndRank) _v170_firstIndex))) ((fun (_v175_laterIndex :
    (PSigma (fun (_v174_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v174_tailOrdinal) = (PSigma.fst _v169_sectorAndRank))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v175_laterIndex)) (fun (_v176_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v177_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v176_replaceCoordinate))), _v1_K))
    (xmlSumElim% ((fun (_v178_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v175_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v179_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v180_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v179_replaceCoordinate)))), _v1_K)) (fun (_v181_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v181_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v181_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v181_longFactorRank))) (PSigma.fst _v175_laterIndex) _v178_firstIndex))) ((fun (_v183_laterIndex :
    (PSigma (fun (_v182_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v182_tailOrdinal) = (PSigma.fst _v175_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v183_laterIndex)) (fun (_v184_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v185_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v184_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v186_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v183_laterIndex)))))), _v1_K) (PSigma.fst _v183_laterIndex)) (PSigma.fst _v175_laterIndex) (PSigma.snd _v183_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v175_laterIndex)))) (PSigma.fst _v169_sectorAndRank) (PSigma.snd _v175_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v169_sectorAndRank)))) (PSigma.snd
    _v169_sectorAndRank))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v10_firstPayload _v11_secondPayload _v12_thirdPayload) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v10_firstPayload _v11_secondPayload _v12_thirdPayload) (fun
    (_v187_replaceCoordinate : _v1_K) => (@Eq _v1_K _v187_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v10_firstPayload _v11_secondPayload _v12_thirdPayload))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v188_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_K _v2_ring (_v7_binaryCounts _v188_sector) (fun (_v189_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v188_sector))) => ((xmlSumElim% ((fun (_v190_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v188_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v191_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v192_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v191_replaceCoordinate))), _v1_K)) (fun
    (_v193_shortFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v193_shortFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v193_shortFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v193_shortFactorRank))) _v188_sector _v190_firstIndex))) ((fun (_v195_laterIndex : (PSigma (fun
    (_v194_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v194_tailOrdinal) = _v188_sector)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v195_laterIndex)) (fun (_v196_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v197_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts _v196_replaceCoordinate))), _v1_K)) (xmlSumElim% ((fun
    (_v198_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v195_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v199_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v200_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v199_replaceCoordinate)))), _v1_K)) (fun (_v201_longFactorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)) (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_firstPayload)) _v201_longFactorRank) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v11_secondPayload)) _v201_longFactorRank) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v12_thirdPayload)) _v201_longFactorRank))) (PSigma.fst _v195_laterIndex) _v198_firstIndex))) ((fun (_v203_laterIndex :
    (PSigma (fun (_v202_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v202_tailOrdinal) = (PSigma.fst _v195_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v203_laterIndex)) (fun (_v204_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v205_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v204_replaceCoordinate)))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v206_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_binaryCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v203_laterIndex)))))), _v1_K) (PSigma.fst _v203_laterIndex)) (PSigma.fst _v195_laterIndex) (PSigma.snd _v203_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v195_laterIndex)))) _v188_sector (PSigma.snd _v195_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v188_sector))) _v189_rank)))))
    (midpointGroupedPayloadIsTheExactProductOfTheTwoEarlierBlocks _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v7_binaryCounts _v10_firstPayload _v11_secondPayload _v12_thirdPayload)))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
