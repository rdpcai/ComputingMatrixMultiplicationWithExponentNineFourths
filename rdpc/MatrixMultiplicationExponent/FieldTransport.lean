import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.FieldTransport

def workingFieldDeleteFiniteIndex (_v1_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_deleted :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size)))
    (_v3_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_size))) (_v4_firstSurvives : (((_v3_first = _v2_deleted) → False) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size) :=
  ((xmlSumElim% ((fun (_v5_fromLeft : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v3_first)) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) (fun (_v6_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => (∀
    (_v7_survives : (((_v6_endpoint = _v2_deleted) → False) : Prop)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_size))) (xmlSumElim% ((fun (_v8_fromLeft : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    _v2_deleted)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_size) (fun (_v9_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => (∀ (_v10_survives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v9_endpoint) → False) : Prop)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size))) (fun (_v11_survives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_size)) → False) : Prop)) => (@False.elim (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size) (_v11_survives rfl)))
    _v2_deleted _v8_fromLeft))) ((fun (_v13_fromRight : (PSigma (fun (_v12_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size _v12_tailIndex) = _v2_deleted)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size (PSigma.fst _v13_fromRight)) (fun (_v14_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => (∀ (_v15_survives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v14_endpoint) → False) : Prop)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size))) (fun (_v16_survives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size (PSigma.fst _v13_fromRight))) → False) : Prop)) => (PSigma.fst _v13_fromRight)) _v2_deleted (PSigma.snd
    _v13_fromRight)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_size _v2_deleted))) _v3_first
    _v5_fromLeft))) ((fun (_v18_fromRight : (PSigma (fun (_v17_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size _v17_tailIndex) = _v3_first)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v18_fromRight)) (fun (_v19_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => (∀
    (_v20_survives : (((_v19_endpoint = _v2_deleted) → False) : Prop)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_size))) (fun (_v21_survives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst
    _v18_fromRight)) = _v2_deleted) → False) : Prop)) => (PSigma.fst _v18_fromRight)) _v3_first (PSigma.snd _v18_fromRight))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_size _v3_first))) _v4_firstSurvives)

theorem working_field_delete_index_is_injective_on_complement (_v1_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_deleted : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_size))) (_v3_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) (_v4_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) : ((∀
    (_v5_firstSurvives : (((_v3_first = _v2_deleted) → False) : Prop)), ((∀ (_v6_secondSurvives : (((_v4_second = _v2_deleted) →
    False) : Prop)), ((((workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v3_first _v5_firstSurvives) =
    (workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v4_second _v6_secondSurvives)) → (_v3_first = _v4_second)) : Prop)) :
    Prop)) : Prop) :=
  (xmlSumElim% ((fun (_v7_fromLeft : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v3_first)) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) (fun (_v8_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀
    (_v9_firstSurvives : (((_v8_endpoint = _v2_deleted) → False) : Prop)), ((∀ (_v10_secondSurvives : (((_v4_second = _v2_deleted)
    → False) : Prop)), ((((workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v8_endpoint _v9_firstSurvives) =
    (workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v4_second _v10_secondSurvives)) → (_v8_endpoint = _v4_second)) : Prop)) :
    Prop)) : Prop)) (xmlSumElim% ((fun (_v11_fromLeft : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    _v4_second)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_size) (fun (_v12_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀ (_v13_firstSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v2_deleted) → False) : Prop)), ((∀
    (_v14_secondSurvives : (((_v12_endpoint = _v2_deleted) → False) : Prop)), ((((workingFieldDeleteFiniteIndex _v1_size
    _v2_deleted (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) _v13_firstSurvives) =
    (workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v12_endpoint _v14_secondSurvives)) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v12_endpoint)) : Prop)) : Prop)) : Prop)) (fun
    (_v15_firstSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v2_deleted) → False) : Prop)) =>
    (fun (_v16_secondSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v2_deleted) → False) :
    Prop)) => (fun (_v17_sameIndex : ((workingFieldDeleteFiniteIndex _v1_size _v2_deleted
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) _v15_firstSurvives) = (workingFieldDeleteFiniteIndex
    _v1_size _v2_deleted (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) _v16_secondSurvives))) => rfl)))
    _v4_second _v11_fromLeft))) ((fun (_v19_fromRight : (PSigma (fun (_v18_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size _v18_tailIndex) = _v4_second)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size (PSigma.fst _v19_fromRight)) (fun (_v20_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀ (_v21_firstSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v2_deleted) → False) : Prop)), ((∀
    (_v22_secondSurvives : (((_v20_endpoint = _v2_deleted) → False) : Prop)), ((((workingFieldDeleteFiniteIndex _v1_size
    _v2_deleted (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) _v21_firstSurvives) =
    (workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v20_endpoint _v22_secondSurvives)) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v20_endpoint)) : Prop)) : Prop)) : Prop)) (xmlSumElim%
    ((fun (_v23_fromLeft : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v2_deleted)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) (fun (_v24_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀
    (_v25_firstSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v24_endpoint) → False) : Prop)),
    ((∀ (_v26_secondSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight)) =
    _v24_endpoint) → False) : Prop)), ((((workingFieldDeleteFiniteIndex _v1_size _v24_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) _v25_firstSurvives) = (workingFieldDeleteFiniteIndex
    _v1_size _v24_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight))
    _v26_secondSurvives)) → ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight)))) : Prop)) : Prop)) : Prop))
    (fun (_v27_firstSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size)) → False) : Prop)) => (fun (_v28_secondSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size)) → False) : Prop)) => (fun (_v29_sameIndex :
    ((workingFieldDeleteFiniteIndex _v1_size (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) _v27_firstSurvives) = (workingFieldDeleteFiniteIndex
    _v1_size (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight)) _v28_secondSurvives))) =>
    (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight))) (_v27_firstSurvives rfl)))))
    _v2_deleted _v23_fromLeft))) ((fun (_v31_fromRight : (PSigma (fun (_v30_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size _v30_tailIndex) = _v2_deleted)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size (PSigma.fst _v31_fromRight)) (fun (_v32_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀ (_v33_firstSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v32_endpoint) → False) : Prop)), ((∀
    (_v34_secondSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight)) =
    _v32_endpoint) → False) : Prop)), ((((workingFieldDeleteFiniteIndex _v1_size _v32_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) _v33_firstSurvives) = (workingFieldDeleteFiniteIndex
    _v1_size _v32_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight))
    _v34_secondSurvives)) → ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight)))) : Prop)) : Prop)) : Prop))
    (fun (_v35_firstSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v31_fromRight))) → False) : Prop)) => (fun
    (_v36_secondSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v31_fromRight))) → False) : Prop)) => (fun
    (_v37_sameIndex : ((workingFieldDeleteFiniteIndex _v1_size (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size
    (PSigma.fst _v31_fromRight)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) _v35_firstSurvives) =
    (workingFieldDeleteFiniteIndex _v1_size (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst
    _v31_fromRight)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight))
    _v36_secondSurvives))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v19_fromRight))) (_v36_secondSurvives (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size) (PSigma.fst _v19_fromRight) (fun (_v38_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size (PSigma.fst _v19_fromRight)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size _v38_endpoint))) rfl
    (PSigma.fst _v31_fromRight) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size) (PSigma.fst _v31_fromRight)
    (fun (_v39_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size) _v39_endpoint (PSigma.fst _v31_fromRight))) rfl (PSigma.fst
    _v19_fromRight) _v37_sameIndex))))))) _v2_deleted (PSigma.snd _v31_fromRight))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_size _v2_deleted))) _v4_second (PSigma.snd
    _v19_fromRight)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_size _v4_second))) _v3_first
    _v7_fromLeft))) ((fun (_v41_fromRight : (PSigma (fun (_v40_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size _v40_tailIndex) = _v3_first)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) (fun (_v42_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀
    (_v43_firstSurvives : (((_v42_endpoint = _v2_deleted) → False) : Prop)), ((∀ (_v44_secondSurvives : (((_v4_second =
    _v2_deleted) → False) : Prop)), ((((workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v42_endpoint _v43_firstSurvives) =
    (workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v4_second _v44_secondSurvives)) → (_v42_endpoint = _v4_second)) : Prop))
    : Prop)) : Prop)) (xmlSumElim% ((fun (_v45_fromLeft : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    _v4_second)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_size) (fun (_v46_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀ (_v47_firstSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) = _v2_deleted) → False) :
    Prop)), ((∀ (_v48_secondSurvives : (((_v46_endpoint = _v2_deleted) → False) : Prop)), ((((workingFieldDeleteFiniteIndex
    _v1_size _v2_deleted (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight))
    _v47_firstSurvives) = (workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v46_endpoint _v48_secondSurvives)) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) = _v46_endpoint)) : Prop)) :
    Prop)) : Prop)) (xmlSumElim% ((fun (_v49_fromLeft : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    _v2_deleted)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_size) (fun (_v50_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀ (_v51_firstSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) = _v50_endpoint) → False) :
    Prop)), ((∀ (_v52_secondSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v50_endpoint) →
    False) : Prop)), ((((workingFieldDeleteFiniteIndex _v1_size _v50_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) _v51_firstSurvives) =
    (workingFieldDeleteFiniteIndex _v1_size _v50_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size)
    _v52_secondSurvives)) → ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size))) : Prop)) : Prop)) : Prop)) (fun (_v53_firstSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size)) → False) : Prop)) => (fun (_v54_secondSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_size)) → False) : Prop)) => (fun (_v55_sameIndex : ((workingFieldDeleteFiniteIndex _v1_size
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size (PSigma.fst _v41_fromRight)) _v53_firstSurvives) = (workingFieldDeleteFiniteIndex _v1_size
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_size) _v54_secondSurvives))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst
    _v41_fromRight)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size)) (_v54_secondSurvives rfl)))))
    _v2_deleted _v49_fromLeft))) ((fun (_v57_fromRight : (PSigma (fun (_v56_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size _v56_tailIndex) = _v2_deleted)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size (PSigma.fst _v57_fromRight)) (fun (_v58_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀ (_v59_firstSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) = _v58_endpoint) → False) :
    Prop)), ((∀ (_v60_secondSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) = _v58_endpoint) →
    False) : Prop)), ((((workingFieldDeleteFiniteIndex _v1_size _v58_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) _v59_firstSurvives) =
    (workingFieldDeleteFiniteIndex _v1_size _v58_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size)
    _v60_secondSurvives)) → ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size))) : Prop)) : Prop)) : Prop)) (fun (_v61_firstSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v57_fromRight))) → False) : Prop)) => (fun
    (_v62_secondSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v57_fromRight))) → False) : Prop)) => (fun
    (_v63_sameIndex : ((workingFieldDeleteFiniteIndex _v1_size (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size
    (PSigma.fst _v57_fromRight)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight))
    _v61_firstSurvives) = (workingFieldDeleteFiniteIndex _v1_size (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size
    (PSigma.fst _v57_fromRight)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size) _v62_secondSurvives))) =>
    (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_size)) (_v61_firstSurvives (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size) (PSigma.fst _v41_fromRight) (fun (_v64_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_size (PSigma.fst _v41_fromRight)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size _v64_endpoint))) rfl
    (PSigma.fst _v57_fromRight) _v63_sameIndex)))))) _v2_deleted (PSigma.snd _v57_fromRight))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_size _v2_deleted))) _v4_second _v45_fromLeft))) ((fun
    (_v66_fromRight : (PSigma (fun (_v65_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size _v65_tailIndex) = _v4_second)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v66_fromRight)) (fun (_v67_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_size))) => ((∀
    (_v68_firstSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) =
    _v2_deleted) → False) : Prop)), ((∀ (_v69_secondSurvives : (((_v67_endpoint = _v2_deleted) → False) : Prop)),
    ((((workingFieldDeleteFiniteIndex _v1_size _v2_deleted (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size
    (PSigma.fst _v41_fromRight)) _v68_firstSurvives) = (workingFieldDeleteFiniteIndex _v1_size _v2_deleted _v67_endpoint
    _v69_secondSurvives)) → ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) =
    _v67_endpoint)) : Prop)) : Prop)) : Prop)) (fun (_v70_firstSurvives :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) = _v2_deleted) → False) :
    Prop)) => (fun (_v71_secondSurvives : ((((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst
    _v66_fromRight)) = _v2_deleted) → False) : Prop)) => (fun (_v72_sameIndex : ((workingFieldDeleteFiniteIndex _v1_size
    _v2_deleted (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) _v70_firstSurvives)
    = (workingFieldDeleteFiniteIndex _v1_size _v2_deleted (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size
    (PSigma.fst _v66_fromRight)) _v71_secondSurvives))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)
    (PSigma.fst _v41_fromRight) (fun (_v73_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size (PSigma.fst _v41_fromRight)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_size _v73_endpoint))) rfl (PSigma.fst _v66_fromRight)
    _v72_sameIndex)))) _v4_second (PSigma.snd _v66_fromRight)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v1_size _v4_second))) _v3_first (PSigma.snd _v41_fromRight))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_size _v3_first)))

theorem working_field_finite_injection_bounds_cardinality (_v1_domainSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_injection : (∀ (_v3_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_domainSize)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_size))) (_v7_injective : ((∀ (_v5_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_domainSize)), ((∀
    (_v6_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_domainSize)), ((((_v4_injection _v5_first) =
    (_v4_injection _v6_second)) → (_v5_first = _v6_second)) : Prop)) : Prop)) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_domainSize _v2_size) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v9_targetSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v11_map : (∀ (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_count)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v9_targetSize))), ((((∀ (_v12_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_count)), ((∀ (_v13_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_count)), ((((_v11_map _v12_first) = (_v11_map _v13_second)) →
    (_v12_first = _v13_second)) : Prop)) : Prop)) : Prop) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_count
    _v9_targetSize)) : Prop)) : Prop)) : Prop)) (fun (_v14_targetSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v16_map : (∀ (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_targetSize)))
    => (fun (_v19_injective : ((∀ (_v17_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((∀ (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((((_v16_map _v17_first) = (_v16_map _v18_second)) → (_v17_first =
    _v18_second)) : Prop)) : Prop)) : Prop)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v14_targetSize))))
    (fun (_v20_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v26_induction : ((∀ (_v21_targetSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v23_map : (∀ (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_count)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v21_targetSize))), ((((∀ (_v24_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_count)), ((∀ (_v25_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_count)), ((((_v23_map _v24_first) = (_v23_map _v25_second)) →
    (_v24_first = _v25_second)) : Prop)) : Prop)) : Prop) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v20_count
    _v21_targetSize)) : Prop)) : Prop)) : Prop)) => (fun (_v27_targetSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v28_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v30_map : (∀ (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v28_count))), ((((∀ (_v31_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))), ((∀ (_v32_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))),
    ((((_v30_map _v31_first) = (_v30_map _v32_second)) → (_v31_first = _v32_second)) : Prop)) : Prop)) : Prop) →
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count)
    _v28_count)) : Prop)) : Prop)) (fun (_v34_map : (∀ (_v33_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v37_injective : ((∀ (_v35_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))), ((∀
    (_v36_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v20_count))), ((((_v34_map _v35_first) = (_v34_map _v36_second)) → (_v35_first = _v36_second)) : Prop)) : Prop)) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (_v34_map (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count))))) (fun (_v38_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v43_induction : ((∀ (_v40_map : (∀ (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_count))), ((((∀ (_v41_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))), ((∀
    (_v42_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v20_count))), ((((_v40_map _v41_first) = (_v40_map _v42_second)) → (_v41_first = _v42_second)) : Prop)) : Prop)) : Prop) →
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count)
    _v38_count)) : Prop)) : Prop)) => (fun (_v45_map : (∀ (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_count)))) => (fun (_v48_injective : ((∀ (_v46_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))), ((∀
    (_v47_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v20_count))), ((((_v45_map _v46_first) = (_v45_map _v47_second)) → (_v46_first = _v47_second)) : Prop)) : Prop)) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v20_count _v38_count (_v26_induction _v38_count (fun (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_count)) => (workingFieldDeleteFiniteIndex _v38_count (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count)) (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v49_index)) (fun (_v50_deletedValue : ((_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v49_index)) = (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v20_count _v49_index (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v49_index) (fun (_v51_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    _v51_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v49_index))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) (_v48_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v49_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) _v50_deletedValue)))))) (fun (_v52_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_count)) => (fun (_v53_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_count)) => (fun (_v58_sameOutput : ((workingFieldDeleteFiniteIndex
    _v38_count (_v45_map (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count)) (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first)) (fun (_v54_deletedValue : ((_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first)) = (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v20_count _v52_first (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first) (fun (_v55_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    _v55_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) (_v48_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) _v54_deletedValue))))) = (workingFieldDeleteFiniteIndex
    _v38_count (_v45_map (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count)) (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second)) (fun (_v56_deletedValue : ((_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second)) = (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v20_count _v53_second (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second) (fun (_v57_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    _v57_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) (_v48_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) _v56_deletedValue))))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSucc_injective _v20_count _v52_first _v53_second (_v48_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second)
    ((working_field_delete_index_is_injective_on_complement _v38_count (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count)) (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first)) (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second))) (fun (_v59_deletedValue : ((_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first)) = (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v20_count _v52_first (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first) (fun (_v60_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    _v60_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) (_v48_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v52_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) _v59_deletedValue)))) (fun (_v61_deletedValue : ((_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second)) = (_v45_map
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v20_count _v53_second (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second) (fun (_v62_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_count))
    _v62_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) (_v48_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_count _v53_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_count) _v61_deletedValue)))) _v58_sameOutput))))))))))))
    _v27_targetSize)))) _v1_domainSize) _v2_size _v4_injection _v7_injective)

end rdpc.MatrixMultiplicationExponent.FieldTransport

end
