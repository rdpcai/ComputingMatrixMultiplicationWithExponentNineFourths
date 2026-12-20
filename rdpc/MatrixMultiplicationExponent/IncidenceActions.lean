import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.IncidenceActions

theorem fiberSum_add (_v1_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_size)) (_v3_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_size)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_size (fun (_v4_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_left
    _v4_position) (_v3_right _v4_position)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_size _v2_left) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_size _v3_right))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((∀ (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v5_size)), ((∀ (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_size)), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_size
    (fun (_v8_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_size)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v6_left _v8_position) (_v7_right _v8_position)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_size _v6_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_size _v7_right)))) : Prop)) : Prop)) (fun (_v9_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v10_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl)) (fun (_v11_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_induction : ((∀ (_v12_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_previous)), ((∀
    (_v13_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v11_previous)), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v14_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v12_left _v14_position) (_v13_right _v14_position)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous _v12_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous _v13_right)))) : Prop)) : Prop)) => (fun (_v16_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous))) => (fun (_v17_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v18_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v18_position)))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v11_previous (fun (_v19_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v19_position))))) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (fun (_v20_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v21_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v22_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v22_position)))
    _v21_position) ((fun (_v23_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v23_position))) _v21_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))) _v20_transport))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v24_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v24_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v25_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v25_position))))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (fun (_v26_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v27_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v28_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v28_position)))
    _v27_position) ((fun (_v29_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v29_position))) _v27_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))) _v26_transport))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v30_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v30_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v31_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v31_position)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))) (fun (_v32_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v33_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v34_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v34_position)))
    _v33_position) ((fun (_v35_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v35_position))) _v33_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))) _v32_transport))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous
    (fun (_v36_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v37_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v37_position)))
    _v36_position) ((fun (_v38_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v38_position))) _v36_position)))) (fun (_v39_transport
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v40_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v41_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v41_position)))
    _v40_position) ((fun (_v42_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v42_position))) _v40_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v39_transport (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v43_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v43_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v44_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v44_position))))) (_v15_induction (fun (_v45_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v45_position))) (fun (_v46_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v46_position)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v47_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v47_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v48_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v48_position))))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v49_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v49_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v50_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v50_position))))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (fun (_v51_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_transport
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v52_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v52_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v53_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v53_position))))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v54_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v54_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v55_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v55_position)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v56_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v56_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v57_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v57_position))))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v58_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v58_position)))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v11_previous (fun (_v59_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v59_position))))) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v60_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v60_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v61_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v61_position))))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (fun (_v62_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v63_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v63_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v64_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v64_position))))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v62_transport (_v17_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v65_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v65_position)))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v11_previous (fun (_v66_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v66_position)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_right_swap (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v11_previous (fun (_v67_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v67_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v68_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v68_position)))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v69_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v69_position)))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v70_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v70_position)))) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v71_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v71_position)))) (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v11_previous (fun (_v72_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v72_position)))) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))))))) _v1_size) _v2_left _v3_right)

end rdpc.MatrixMultiplicationExponent.IncidenceActions

end
