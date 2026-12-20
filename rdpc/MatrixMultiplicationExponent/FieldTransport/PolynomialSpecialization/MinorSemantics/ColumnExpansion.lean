import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorSemantics.ColumnExpansion

def omittedColumnOrItsRemainingIndex (_v1_orderPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_omittedColumn
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_orderPredecessor))) (_v3_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_orderPredecessor))) : (xmlCoproduct% ((_v2_omittedColumn =
    _v3_column)) ((PSigma (fun (_v4_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_orderPredecessor)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_orderPredecessor) _v2_omittedColumn _v4_firstField) =
    _v3_column))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_omittedPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_trialBound))), (∀
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_trialBound))), (xmlCoproduct% ((_v6_omittedPosition = _v7_index)) ((PSigma (fun (_v8_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_trialBound)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_trialBound) _v6_omittedPosition _v8_firstField) = _v7_index))))))))
    (fun (_v9_pointOmitted : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (xmlSumElim% ((fun (_v11_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    _v9_pointOmitted)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v12_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (xmlCoproduct% ((_v12_replaceCoordinate = _v10_index)) ((PSigma (fun (_v13_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v12_replaceCoordinate _v13_firstField) = _v10_index)))))) (xmlSumElim% ((fun (_v14_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = _v10_index))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v15_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    _v15_replaceCoordinate)) ((PSigma (fun (_v16_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v16_firstField) = _v15_replaceCoordinate)))))) (xmlSumInl% (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma (fun (_v17_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v17_firstField) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rfl)) _v10_index _v14_leftCase))) ((fun (_v19_rightCase : (PSigma
    (fun (_v18_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v18_firstField) = _v10_index)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v19_rightCase)) (fun (_v20_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    _v20_replaceCoordinate)) ((PSigma (fun (_v21_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v21_firstField) = _v20_replaceCoordinate)))))) (xmlSumInr% (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v19_rightCase)))) ((PSigma (fun (_v22_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v22_firstField) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v19_rightCase)))))) ((PSigma.mk (PSigma.fst _v19_rightCase)
    rfl))) _v10_index (PSigma.snd _v19_rightCase)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_index))) _v9_pointOmitted _v11_leftCase))) ((fun (_v24_rightCase :
    (PSigma (fun (_v23_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v23_firstField) = _v9_pointOmitted)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v24_rightCase)) (fun (_v25_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (xmlCoproduct% ((_v25_replaceCoordinate = _v10_index)) ((PSigma
    (fun (_v26_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v25_replaceCoordinate _v26_firstField) = _v10_index)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v24_rightCase)) = _v10_index)) ((PSigma (fun (_v27_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v24_rightCase)) _v27_firstField) = _v10_index))))) (PSigma.fst _v24_rightCase)) _v9_pointOmitted (PSigma.snd
    _v24_rightCase)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_pointOmitted))))) (fun (_v28_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v32_previousTrial : (∀ (_v29_omittedPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))), (∀ (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound))), (xmlCoproduct% ((_v29_omittedPosition =
    _v30_index)) ((PSigma (fun (_v31_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_previousTrialBound)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) _v29_omittedPosition _v31_firstField) =
    _v30_index)))))))) => (fun (_v33_pointOmitted : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)))) => (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)))) => (xmlSumElim% ((fun (_v35_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) = _v33_pointOmitted)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (fun (_v36_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)))) => (xmlCoproduct% ((_v36_replaceCoordinate = _v34_index)) ((PSigma (fun (_v37_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) _v36_replaceCoordinate _v37_firstField) = _v34_index)))))) (xmlSumElim% ((fun (_v38_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) = _v34_index)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) (fun (_v39_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)))) => (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) = _v39_replaceCoordinate)) ((PSigma (fun (_v40_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) _v40_firstField) =
    _v39_replaceCoordinate)))))) (xmlSumInl% (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)))) ((PSigma (fun (_v41_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) _v41_firstField) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)))))) (rfl)) _v34_index _v38_leftCase))) ((fun (_v43_rightCase : (PSigma (fun (_v42_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) _v42_firstField) = _v34_index)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v43_rightCase)) (fun (_v44_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)))) => (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) = _v44_replaceCoordinate)) ((PSigma (fun (_v45_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) _v45_firstField) =
    _v44_replaceCoordinate)))))) (xmlSumInr% (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v43_rightCase)))) ((PSigma (fun (_v46_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) _v46_firstField) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v43_rightCase)))))) ((PSigma.mk (PSigma.fst _v43_rightCase) rfl))) _v34_index
    (PSigma.snd _v43_rightCase)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) _v34_index))) _v33_pointOmitted
    _v35_leftCase))) ((fun (_v48_rightCase : (PSigma (fun (_v47_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) _v47_firstField) = _v33_pointOmitted)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) (fun (_v49_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)))) => (xmlCoproduct% ((_v49_replaceCoordinate
    = _v34_index)) ((PSigma (fun (_v50_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) _v49_replaceCoordinate _v50_firstField) = _v34_index)))))) (xmlSumElim% ((fun (_v51_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) = _v34_index)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) (fun (_v52_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)))) => (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) = _v52_replaceCoordinate)) ((PSigma (fun (_v53_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) _v53_firstField)
    = _v52_replaceCoordinate)))))) (xmlSumInr% (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)))) ((PSigma (fun (_v54_firstField : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) _v54_firstField)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)))))) ((PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_previousTrialBound)
    rfl))) _v34_index _v51_leftCase))) ((fun (_v56_rightCase : (PSigma (fun (_v55_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) _v55_firstField) = _v34_index)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v56_rightCase)) (fun (_v57_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)))) => (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) = _v57_replaceCoordinate)) ((PSigma (fun (_v58_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) _v58_firstField)
    = _v57_replaceCoordinate)))))) (xmlSumElim% ((fun (_v59_leftCase : ((PSigma.fst _v48_rightCase) = (PSigma.fst
    _v56_rightCase))) => (xmlSumInl% (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v56_rightCase)))) ((PSigma (fun (_v60_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) _v60_firstField)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v56_rightCase)))))) ((@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound)) (PSigma.fst _v48_rightCase) (fun
    (_v61_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) _v61_replaceCoordinate))) rfl (PSigma.fst
    _v56_rightCase) _v59_leftCase))))) ((fun (_v63_rightCase : (PSigma (fun (_v62_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_previousTrialBound)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase) _v62_firstField) =
    (PSigma.fst _v56_rightCase))))) => (xmlSumInr% (((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v56_rightCase)))) ((PSigma (fun (_v64_firstField :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase)) _v64_firstField)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (PSigma.fst _v56_rightCase)))))) ((PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v28_previousTrialBound (PSigma.fst _v63_rightCase)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase) (PSigma.fst
    _v63_rightCase)) (fun (_v65_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) (PSigma.fst _v48_rightCase) (PSigma.fst
    _v63_rightCase))) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) _v65_replaceCoordinate))) rfl (PSigma.fst
    _v56_rightCase) (PSigma.snd _v63_rightCase))))))) ((_v32_previousTrial (PSigma.fst _v48_rightCase) (PSigma.fst
    _v56_rightCase)))) _v34_index (PSigma.snd _v56_rightCase)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) _v34_index))) _v33_pointOmitted (PSigma.snd
    _v48_rightCase)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_previousTrialBound) _v33_pointOmitted))))))) _v1_orderPredecessor)
    _v2_omittedColumn _v3_column)

end rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorSemantics.ColumnExpansion

end
