import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.Part1

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion

theorem companionShiftPreservesScaling (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_column : (CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) (_v5_scalar : _v1_F) : ((companionShift _v1_F _v2_ring _v3_dimensionMinusTwo (columnScale _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar)) = (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_column) _v5_scalar)) :=
  (coefficientColumnsEqualFromTheirReads _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar)) (columnScale _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_column) _v5_scalar) (fun (_v6_columnIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_column) _v6_columnIndex)) (fun
    (_v7_rewriteIndex : _v1_F) => (@Eq _v1_F (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar)) _v6_columnIndex)
    _v7_rewriteIndex)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (xmlSumElim% ((fun (_v8_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) = _v6_columnIndex)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (fun (_v9_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) _v6_columnIndex _v8_atHead))) ((fun
    (_v11_inTail : (PSigma (fun (_v10_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v10_predecessorIndex) = _v6_columnIndex)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v11_inTail)) (fun (_v12_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v11_inTail))) (xmlSumElim% ((fun (_v13_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v11_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v14_rewriteIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v11_inTail) _v13_atHead))) ((fun
    (_v16_inTail : (PSigma (fun (_v15_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo))
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v15_predecessorIndex) = (PSigma.fst
    _v11_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v16_inTail)) (fun
    (_v17_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v11_inTail) (PSigma.snd _v16_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v11_inTail))))) _v6_columnIndex (PSigma.snd _v11_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v6_columnIndex)))) (fun (_v18_rewriteIndex : _v1_F) => (@Eq _v1_F (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar)) _v6_columnIndex) _v18_rewriteIndex)) (@Eq.ndrec _v1_F (xmlSumElim% ((fun
    (_v19_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) = _v6_columnIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (fun (_v20_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => _v1_F) (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) _v6_columnIndex _v19_atHead))) ((fun
    (_v22_inTail : (PSigma (fun (_v21_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v21_predecessorIndex) = _v6_columnIndex)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v22_inTail)) (fun (_v23_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (PSigma.fst _v22_inTail))) (xmlSumElim% ((fun
    (_v24_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v22_inTail))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v25_rewriteIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v22_inTail) _v24_atHead))) ((fun (_v27_inTail : (PSigma (fun (_v26_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v26_predecessorIndex) = (PSigma.fst
    _v22_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v27_inTail)) (fun
    (_v28_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v22_inTail) (PSigma.snd _v27_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v22_inTail))))) _v6_columnIndex (PSigma.snd _v22_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v6_columnIndex))) (fun (_v29_rewriteIndex : _v1_F) => (@Eq _v1_F (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar)) _v6_columnIndex) _v29_rewriteIndex)) (companionShiftRead _v1_F _v2_ring
    _v3_dimensionMinusTwo (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar) _v6_columnIndex)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (xmlSumElim% ((fun (_v30_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) = _v6_columnIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (fun (_v31_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => _v1_F) (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v6_columnIndex _v30_atHead))) ((fun (_v33_inTail : (PSigma (fun (_v32_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v32_predecessorIndex) = _v6_columnIndex)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v33_inTail)) (fun (_v34_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v33_inTail))) (xmlSumElim% ((fun (_v35_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v33_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v36_rewriteIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v33_inTail) _v35_atHead))) ((fun
    (_v38_inTail : (PSigma (fun (_v37_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo))
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v37_predecessorIndex) = (PSigma.fst
    _v33_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v38_inTail)) (fun
    (_v39_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v33_inTail) (PSigma.snd _v38_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v33_inTail))))) _v6_columnIndex (PSigma.snd _v33_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v6_columnIndex)))) (xmlSumElim% ((fun (_v40_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) = _v6_columnIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (fun (_v41_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => ((xmlSumElim% ((fun (_v42_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) = _v41_rewriteIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (fun (_v43_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => _v1_F) (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) _v41_rewriteIndex _v42_atHead))) ((fun
    (_v45_inTail : (PSigma (fun (_v44_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v44_predecessorIndex) = _v41_rewriteIndex)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v45_inTail)) (fun (_v46_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (PSigma.fst _v45_inTail))) (xmlSumElim% ((fun
    (_v47_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v45_inTail))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v48_rewriteIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v45_inTail) _v47_atHead))) ((fun (_v50_inTail : (PSigma (fun (_v49_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v49_predecessorIndex) = (PSigma.fst
    _v45_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v50_inTail)) (fun
    (_v51_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v45_inTail) (PSigma.snd _v50_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v45_inTail))))) _v41_rewriteIndex (PSigma.snd _v45_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v41_rewriteIndex))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (xmlSumElim% ((fun (_v52_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) = _v41_rewriteIndex)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (fun (_v53_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) _v41_rewriteIndex _v52_atHead))) ((fun
    (_v55_inTail : (PSigma (fun (_v54_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v54_predecessorIndex) = _v41_rewriteIndex)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v55_inTail)) (fun (_v56_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v55_inTail))) (xmlSumElim% ((fun (_v57_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v55_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v58_rewriteIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v55_inTail) _v57_atHead))) ((fun
    (_v60_inTail : (PSigma (fun (_v59_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo))
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v59_predecessorIndex) = (PSigma.fst
    _v55_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v60_inTail)) (fun
    (_v61_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v55_inTail) (PSigma.snd _v60_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v55_inTail))))) _v41_rewriteIndex (PSigma.snd _v55_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v41_rewriteIndex)))))) (columnScaleRead _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v6_columnIndex _v40_atHead))) ((fun (_v63_inTail : (PSigma (fun (_v62_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v62_predecessorIndex) = _v6_columnIndex)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail)) (fun (_v64_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => ((xmlSumElim% ((fun (_v65_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) = _v64_rewriteIndex)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (fun (_v66_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v64_rewriteIndex _v65_atHead))) ((fun (_v68_inTail : (PSigma (fun (_v67_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v67_predecessorIndex) = _v64_rewriteIndex))))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v68_inTail)) (fun (_v69_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (PSigma.fst _v68_inTail))) (xmlSumElim% ((fun
    (_v70_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v68_inTail))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v71_rewriteIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v68_inTail) _v70_atHead))) ((fun (_v73_inTail : (PSigma (fun (_v72_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v72_predecessorIndex) = (PSigma.fst
    _v68_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v73_inTail)) (fun
    (_v74_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v68_inTail) (PSigma.snd _v73_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v68_inTail))))) _v64_rewriteIndex (PSigma.snd _v68_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v64_rewriteIndex))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (xmlSumElim% ((fun (_v75_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) = _v64_rewriteIndex)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (fun (_v76_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) _v64_rewriteIndex _v75_atHead))) ((fun
    (_v78_inTail : (PSigma (fun (_v77_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v77_predecessorIndex) = _v64_rewriteIndex)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v78_inTail)) (fun (_v79_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v78_inTail))) (xmlSumElim% ((fun (_v80_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v78_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v81_rewriteIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v78_inTail) _v80_atHead))) ((fun
    (_v83_inTail : (PSigma (fun (_v82_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo))
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v82_predecessorIndex) = (PSigma.fst
    _v78_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v83_inTail)) (fun
    (_v84_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v78_inTail) (PSigma.snd _v83_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v78_inTail))))) _v64_rewriteIndex (PSigma.snd _v78_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v64_rewriteIndex)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v5_scalar (xmlSumElim% ((fun (_v85_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) =
    (PSigma.fst _v63_inTail))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v86_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v85_atHead))) ((fun
    (_v88_inTail : (PSigma (fun (_v87_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo))
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v87_predecessorIndex) = (PSigma.fst
    _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v88_inTail)) (fun
    (_v89_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v88_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v63_inTail)))))) (fun (_v90_rewriteIndex : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail))) (xmlSumElim% ((fun
    (_v91_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v92_rewriteIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v91_atHead))) ((fun (_v94_inTail : (PSigma (fun (_v93_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v93_predecessorIndex) = (PSigma.fst
    _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v94_inTail)) (fun
    (_v95_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v94_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v63_inTail))))) _v90_rewriteIndex)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail)))) (xmlSumElim% ((fun (_v96_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v97_rewriteIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v96_atHead))) ((fun (_v99_inTail : (PSigma (fun (_v98_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v98_predecessorIndex) = (PSigma.fst
    _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v99_inTail)) (fun
    (_v100_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v99_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    (PSigma.fst _v63_inTail))))) (fun (_v101_rewriteIndex : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail))) (xmlSumElim% ((fun
    (_v102_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail)))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v103_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v102_atHead))) ((fun (_v105_inTail : (PSigma (fun (_v104_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v104_predecessorIndex) = (PSigma.fst
    _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v105_inTail)) (fun
    (_v106_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v105_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail))))) _v101_rewriteIndex)) (@Eq.ndrec _v1_F (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail))) (fun
    (_v107_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail))) (xmlSumElim% ((fun (_v108_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v109_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v108_atHead))) ((fun (_v111_inTail : (PSigma (fun (_v110_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v110_predecessorIndex) = (PSigma.fst
    _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v111_inTail)) (fun
    (_v112_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v111_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    _v107_rewriteIndex (xmlSumElim% ((fun (_v113_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v114_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v113_atHead))) ((fun (_v116_inTail : (PSigma (fun (_v115_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v115_predecessorIndex) = (PSigma.fst
    _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v116_inTail)) (fun
    (_v117_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v116_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v5_scalar (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail)))) (columnScaleRead
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v5_scalar (xmlSumElim% ((fun (_v118_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)
    = (PSigma.fst _v63_inTail))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v119_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v118_atHead))) ((fun
    (_v121_inTail : (PSigma (fun (_v120_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v120_predecessorIndex) = (PSigma.fst _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v121_inTail)) (fun
    (_v122_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v121_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail)))))) (@Eq.ndrec _v1_F (xmlSumElim% ((fun (_v123_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v124_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v123_atHead))) ((fun (_v126_inTail : (PSigma (fun (_v125_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v125_predecessorIndex) = (PSigma.fst
    _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v126_inTail)) (fun
    (_v127_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v126_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail)))) (fun (_v128_rewriteIndex : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_scalar (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail)))) (xmlSumElim% ((fun
    (_v129_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail)))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v130_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v129_atHead))) ((fun (_v132_inTail : (PSigma (fun (_v131_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v131_predecessorIndex) = (PSigma.fst
    _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v132_inTail)) (fun
    (_v133_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v132_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail)))) _v128_rewriteIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (xmlSumElim% ((fun (_v134_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v135_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v134_atHead))) ((fun
    (_v137_inTail : (PSigma (fun (_v136_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v136_predecessorIndex) = (PSigma.fst _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v137_inTail)) (fun
    (_v138_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v137_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail))))) (xmlSumElim% ((fun (_v139_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v140_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => ((xmlSumElim% ((fun (_v141_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_dimensionMinusTwo) = _v140_rewriteIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v142_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v140_rewriteIndex _v141_atHead))) ((fun (_v144_inTail : (PSigma (fun (_v143_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v143_predecessorIndex) =
    _v140_rewriteIndex)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v144_inTail)) (fun
    (_v145_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) _v140_rewriteIndex
    (PSigma.snd _v144_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    _v140_rewriteIndex))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (xmlSumElim% ((fun
    (_v146_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = _v140_rewriteIndex)) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v147_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) _v140_rewriteIndex _v146_atHead))) ((fun
    (_v149_inTail : (PSigma (fun (_v148_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v148_predecessorIndex) = _v140_rewriteIndex)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v149_inTail)) (fun
    (_v150_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) _v140_rewriteIndex
    (PSigma.snd _v149_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    _v140_rewriteIndex)))))) (columnScaleRead _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column _v5_scalar (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v139_atHead))) ((fun
    (_v152_inTail : (PSigma (fun (_v151_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v151_predecessorIndex) = (PSigma.fst _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v152_inTail)) (fun
    (_v153_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => ((xmlSumElim% ((fun (_v154_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_dimensionMinusTwo) = _v153_rewriteIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v155_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column _v5_scalar) (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v153_rewriteIndex _v154_atHead))) ((fun (_v157_inTail : (PSigma (fun (_v156_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimensionMinusTwo)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo _v156_predecessorIndex) =
    _v153_rewriteIndex)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v157_inTail)) (fun
    (_v158_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) _v153_rewriteIndex
    (PSigma.snd _v157_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    _v153_rewriteIndex))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (xmlSumElim% ((fun
    (_v159_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = _v153_rewriteIndex)) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v160_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) _v153_rewriteIndex _v159_atHead))) ((fun
    (_v162_inTail : (PSigma (fun (_v161_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v161_predecessorIndex) = _v153_rewriteIndex)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v162_inTail)) (fun
    (_v163_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) _v153_rewriteIndex
    (PSigma.snd _v162_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo
    _v153_rewriteIndex)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v164_rewriteIndex : _v1_F) => (@Eq _v1_F
    _v164_rewriteIndex (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring _v5_scalar)) (PSigma.fst _v63_inTail) (PSigma.snd
    _v152_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v3_dimensionMinusTwo (PSigma.fst
    _v63_inTail)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail))) (xmlSumElim% ((fun (_v165_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v166_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v165_atHead))) ((fun
    (_v168_inTail : (PSigma (fun (_v167_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v167_predecessorIndex) = (PSigma.fst _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v168_inTail)) (fun
    (_v169_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v168_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v5_scalar (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail))) (xmlSumElim% ((fun (_v170_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v171_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v170_atHead))) ((fun
    (_v173_inTail : (PSigma (fun (_v172_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v172_predecessorIndex) = (PSigma.fst _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v173_inTail)) (fun
    (_v174_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v173_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail)))))) (fun (_v175_rewriteIndex : _v1_F) => (@Eq _v1_F _v175_rewriteIndex
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail))) (xmlSumElim% ((fun (_v176_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v177_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v176_atHead))) ((fun
    (_v179_inTail : (PSigma (fun (_v178_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v178_predecessorIndex) = (PSigma.fst _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v179_inTail)) (fun
    (_v180_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v179_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v5_scalar (xmlSumElim% ((fun (_v181_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)
    = (PSigma.fst _v63_inTail))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun (_v182_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v181_atHead))) ((fun
    (_v184_inTail : (PSigma (fun (_v183_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v183_predecessorIndex) = (PSigma.fst _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v184_inTail)) (fun
    (_v185_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v184_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_F
    _v2_ring _v5_scalar (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (PSigma.fst _v63_inTail))) (xmlSumElim% ((fun
    (_v186_atHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v63_inTail)))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v187_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v63_inTail) _v186_atHead))) ((fun
    (_v189_inTail : (PSigma (fun (_v188_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v188_predecessorIndex) = (PSigma.fst _v63_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v189_inTail)) (fun
    (_v190_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v63_inTail) (PSigma.snd _v189_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v63_inTail))))))) _v6_columnIndex (PSigma.snd _v63_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v6_columnIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_column) _v6_columnIndex)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v5_scalar (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_column) _v6_columnIndex)) (fun (_v191_rewriteIndex : _v1_F) => (@Eq _v1_F _v191_rewriteIndex
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_column) _v6_columnIndex)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (xmlSumElim% ((fun (_v192_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) = _v6_columnIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (fun (_v193_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => _v1_F) (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v6_columnIndex _v192_atHead))) ((fun (_v195_inTail : (PSigma (fun (_v194_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v194_predecessorIndex) = _v6_columnIndex)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v195_inTail)) (fun (_v196_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v195_inTail))) (xmlSumElim% ((fun (_v197_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v195_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v198_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v195_inTail) _v197_atHead)))
    ((fun (_v200_inTail : (PSigma (fun (_v199_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v199_predecessorIndex) = (PSigma.fst _v195_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v200_inTail)) (fun
    (_v201_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v195_inTail) (PSigma.snd _v200_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v195_inTail))))) _v6_columnIndex (PSigma.snd _v195_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v6_columnIndex)))) (@Eq.ndrec _v1_F (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_column) _v6_columnIndex) (fun
    (_v202_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_column) _v6_columnIndex)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v5_scalar _v202_rewriteIndex))) rfl (xmlSumElim% ((fun (_v203_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) = _v6_columnIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (fun (_v204_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => _v1_F) (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v6_columnIndex _v203_atHead))) ((fun (_v206_inTail : (PSigma (fun (_v205_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v205_predecessorIndex) = _v6_columnIndex)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v206_inTail)) (fun (_v207_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_column (widenColumnIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) (PSigma.fst _v206_inTail))) (xmlSumElim% ((fun (_v208_atHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) = (PSigma.fst _v206_inTail))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo) (fun
    (_v209_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v4_column (lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (PSigma.fst _v206_inTail) _v208_atHead)))
    ((fun (_v211_inTail : (PSigma (fun (_v210_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_dimensionMinusTwo)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo
    _v210_predecessorIndex) = (PSigma.fst _v206_inTail))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimensionMinusTwo (PSigma.fst _v211_inTail)) (fun
    (_v212_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (PSigma.fst
    _v206_inTail) (PSigma.snd _v211_inTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v3_dimensionMinusTwo (PSigma.fst _v206_inTail))))) _v6_columnIndex (PSigma.snd _v206_inTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v6_columnIndex))) (companionShiftRead _v1_F _v2_ring _v3_dimensionMinusTwo _v4_column
    _v6_columnIndex)))) (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_column) _v5_scalar) _v6_columnIndex)
    (@Eq.ndrec _v1_F (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_column) _v5_scalar) _v6_columnIndex) (fun
    (_v213_rewriteIndex : _v1_F) => (@Eq _v1_F _v213_rewriteIndex (readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (columnScale _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_column) _v5_scalar) _v6_columnIndex))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v5_scalar (readCoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_column) _v6_columnIndex)) (columnScaleRead _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (companionShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_column) _v5_scalar _v6_columnIndex)))))

def originalCompanionShift (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (CyclicShift _v1_F _v2_ring
    _v3_dimensionMinusTwo) :=
  (PSigma.mk (fun (_v4_column : (CoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => (companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_column)) (And.intro (fun (_v5_column : (CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (fun (_v6_other : (CoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => (companionShiftPreservesAddition _v1_F
    _v2_ring _v3_dimensionMinusTwo _v5_column _v6_other))) (And.intro (fun (_v7_column : (CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (fun (_v8_scalar : _v1_F) => (companionShiftPreservesScaling _v1_F _v2_ring _v3_dimensionMinusTwo
    _v7_column _v8_scalar))) (fun (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) => (companionShiftAdvancesNonfinalBasis _v1_F
    _v2_ring _v3_dimensionMinusTwo _v9_index)))))

def companionCoefficientRing (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing (CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) :=
  (cyclicCoefficientRing _v1_F _v2_ring _v3_dimensionMinusTwo (originalCompanionShift _v1_F _v2_ring _v3_dimensionMinusTwo))

def companionShiftPower (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_column : (CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) : (CoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) :=
  (cyclicShiftPower _v1_F _v2_ring _v3_dimensionMinusTwo (originalCompanionShift _v1_F _v2_ring _v3_dimensionMinusTwo) _v4_exponent _v5_column)

def naturalColumnOrdinalSplitData (_v1_smaller : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_larger :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_bound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_smaller
    _v2_larger)) : (PSigma (fun (_v4_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (_v2_larger =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_smaller _v4_gap)))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_arg : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v7_arg : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_trialBound _v6_arg)), (PSigma (fun (_v8_gap :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (_v6_arg = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_trialBound _v8_gap))))))) (fun (_v9_larger : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_bound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_larger)) =>
    (PSigma.mk _v9_larger (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_larger) (fun
    (_v11_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_larger))) rfl _v9_larger
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v9_larger))))) (fun (_v12_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v16_previousTrial : (∀ (_v13_arg :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v14_arg : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v12_previousTrialBound _v13_arg)), (PSigma (fun (_v15_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (_v13_arg =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_previousTrialBound _v15_gap))))))) => (fun (_v17_larger :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v18_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v19_arg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) _v18_trialBound)), (PSigma (fun (_v20_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (_v18_trialBound = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) _v20_gap)))))) (fun (_v21_impossibleBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim (PSigma (fun (_v22_gap :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) _v22_gap)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero _v12_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) _v21_impossibleBound)))) (fun (_v23_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v26_previousTrial : (∀ (_v24_arg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) _v23_previousTrialBound)), (PSigma (fun (_v25_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (_v23_previousTrialBound = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousTrialBound) _v25_gap)))))) => (fun (_v27_bound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v23_previousTrialBound))) => ((fun
    (_v29_gapAndEvidence : (PSigma (fun (_v28_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (_v23_previousTrialBound
    = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_previousTrialBound _v28_gap))))) => (PSigma.mk (PSigma.fst
    _v29_gapAndEvidence) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v12_previousTrialBound (PSigma.fst _v29_gapAndEvidence))) (fun (_v30_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v23_previousTrialBound) _v30_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_previousTrialBound (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v23_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_previousTrialBound (PSigma.fst _v29_gapAndEvidence)) (PSigma.snd
    _v29_gapAndEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (PSigma.fst _v29_gapAndEvidence)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (PSigma.fst _v29_gapAndEvidence)) (fun (_v32_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v32_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound) (PSigma.fst _v29_gapAndEvidence)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_previousTrialBound (PSigma.fst _v29_gapAndEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v12_previousTrialBound (PSigma.fst _v29_gapAndEvidence))))))
    (_v16_previousTrial _v23_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    _v12_previousTrialBound _v23_previousTrialBound _v27_bound)))))) _v17_larger)))) _v1_smaller) _v2_larger _v3_bound)

opaque explicitCompanionUnitsMultiply (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstUnit : _v1_F) (_v4_secondUnit : _v1_F) (_v5_firstInverse :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v3_firstUnit)) (_v6_secondInverse :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v4_secondUnit)) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit)) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) (PSigma.fst
    _v6_secondInverse)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (fun (_v7_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) (PSigma.fst
    _v6_secondInverse)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit))
    _v7_rewriteIndex)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) _v3_firstUnit)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit)) (fun
    (_v8_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) (PSigma.fst
    _v6_secondInverse)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit))
    _v8_rewriteIndex)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    _v5_firstInverse) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit))) (fun
    (_v9_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) (PSigma.fst
    _v6_secondInverse)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit))
    _v9_rewriteIndex)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    _v5_firstInverse) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit (PSigma.fst _v6_secondInverse))
    _v4_secondUnit)) (fun (_v10_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) (PSigma.fst
    _v6_secondInverse)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit))
    _v10_rewriteIndex)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    _v5_firstInverse) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v3_firstUnit)
    _v4_secondUnit)) (fun (_v11_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) (PSigma.fst
    _v6_secondInverse)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit))
    _v11_rewriteIndex)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    _v5_firstInverse) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit))) (fun (_v12_rewriteIndex :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) (PSigma.fst
    _v6_secondInverse)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit))
    _v12_rewriteIndex)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (PSigma.fst _v5_firstInverse)
    (PSigma.fst _v6_secondInverse) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit
    _v4_secondUnit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v6_secondInverse) _v3_firstUnit) _v4_secondUnit)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit)) (fun (_v13_rewriteIndex :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) _v13_rewriteIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v6_secondInverse) _v3_firstUnit) _v4_secondUnit) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v6_secondInverse) _v3_firstUnit) _v4_secondUnit) (fun (_v14_rewriteIndex : _v1_F) => (@Eq _v1_F
    _v14_rewriteIndex (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v3_firstUnit)
    _v4_secondUnit))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit _v4_secondUnit))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v3_firstUnit
    _v4_secondUnit)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v3_firstUnit (PSigma.fst _v6_secondInverse)) _v4_secondUnit)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v3_firstUnit) (fun
    (_v15_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    _v5_firstInverse) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v3_firstUnit)
    _v4_secondUnit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v15_rewriteIndex _v4_secondUnit)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit (PSigma.fst _v6_secondInverse))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v3_firstUnit)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit (PSigma.fst _v6_secondInverse))
    _v4_secondUnit) (fun (_v16_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v5_firstInverse) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit (PSigma.fst _v6_secondInverse))
    _v4_secondUnit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse)
    _v16_rewriteIndex))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v3_firstUnit (PSigma.fst _v6_secondInverse)
    _v4_secondUnit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) _v3_firstUnit)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst _v5_firstInverse) _v3_firstUnit) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit)) (fun (_v17_rewriteIndex : _v1_F) => (@Eq _v1_F _v17_rewriteIndex
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v5_firstInverse) _v3_firstUnit) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst _v6_secondInverse) _v4_secondUnit)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst _v5_firstInverse) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_firstUnit
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (PSigma.fst _v5_firstInverse) _v3_firstUnit
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit))
    (fun (_v18_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_firstInverse) _v3_firstUnit)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit))
    _v18_rewriteIndex)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    _v5_firstInverse) _v3_firstUnit) (fun (_v19_rewriteIndex : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst _v5_firstInverse) _v3_firstUnit) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (PSigma.fst _v6_secondInverse) _v4_secondUnit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v19_rewriteIndex (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse)
    _v4_secondUnit)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (PSigma.snd _v5_firstInverse))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit) (fun
    (_v20_rewriteIndex : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst _v6_secondInverse) _v4_secondUnit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v20_rewriteIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (PSigma.snd _v6_secondInverse))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))

opaque explicitCompanionUnitPower (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_unit : _v1_F) (_v4_inverse : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v3_unit))
    (_v5_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_unit _v5_exponent)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_unit _v6_trialBound))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun (_v7_rewriteIndex : _v1_F) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v7_rewriteIndex)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_unit
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v3_unit rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v8_rewriteIndex : _v1_F) => (@Eq _v1_F
    _v8_rewriteIndex (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_unit
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero _v1_F _v2_ring _v3_unit))) (fun (_v9_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_previousTrial :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_unit _v9_previousTrialBound))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_unit _v9_previousTrialBound) _v3_unit) (fun (_v11_rewriteIndex : _v1_F) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v11_rewriteIndex))
    (explicitCompanionUnitsMultiply _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_unit
    _v9_previousTrialBound) _v3_unit _v10_previousTrial _v4_inverse) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_unit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_unit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)) (fun (_v12_rewriteIndex : _v1_F) => (@Eq _v1_F
    _v12_rewriteIndex (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_unit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_unit _v9_previousTrialBound) _v3_unit) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_succ _v1_F _v2_ring
    _v3_unit _v9_previousTrialBound))))) _v5_exponent)

theorem companionGeneratorPowersAreItsOrbit (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow (CoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (companionCoefficientRing _v1_F _v2_ring _v3_dimensionMinusTwo) (columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_exponent) = (companionShiftPower _v1_F
    _v2_ring _v3_dimensionMinusTwo _v4_exponent (columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) :=
  (cyclicGeneratorPowersAreItsOrbit _v1_F _v2_ring _v3_dimensionMinusTwo (originalCompanionShift _v1_F _v2_ring _v3_dimensionMinusTwo) _v4_exponent)

theorem companionOrbitGivesEveryBasisVector (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_basisIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) (_v6_matchesExponent : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v5_basisIndex) = _v4_exponent)) : ((companionShiftPower _v1_F _v2_ring _v3_dimensionMinusTwo
    _v4_exponent (columnBasisVector _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) = (columnBasisVector _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) _v5_basisIndex)) :=
  (cyclicOrbitGivesEveryBasisVector _v1_F _v2_ring _v3_dimensionMinusTwo (originalCompanionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo) _v4_exponent _v5_basisIndex _v6_matchesExponent)

def companionProduct (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) (_v5_right : (CoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) : (CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) :=
  (cyclicProduct _v1_F _v2_ring _v3_dimensionMinusTwo (originalCompanionShift _v1_F _v2_ring _v3_dimensionMinusTwo) _v4_left _v5_right)

theorem companionShiftPowerCommutesWithProduct (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_dimensionMinusTwo :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_column : (CoefficientColumn _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (_v6_right : (CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) : ((companionShiftPower _v1_F _v2_ring _v3_dimensionMinusTwo _v4_exponent (companionProduct _v1_F
    _v2_ring _v3_dimensionMinusTwo _v5_column _v6_right)) = (companionProduct _v1_F _v2_ring _v3_dimensionMinusTwo _v5_column
    (companionShiftPower _v1_F _v2_ring _v3_dimensionMinusTwo _v4_exponent _v6_right))) :=
  (cyclicShiftPowerCommutesWithProduct _v1_F _v2_ring _v3_dimensionMinusTwo (originalCompanionShift _v1_F _v2_ring _v3_dimensionMinusTwo) _v4_exponent _v5_column _v6_right)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion

end
