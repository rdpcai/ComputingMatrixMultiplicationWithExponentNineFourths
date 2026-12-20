import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath.Part3

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath

def remainingWidth (_v1_start : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_end :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (fun
    (_v5_end : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v5_end) (fun (_v6_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_induction : (∀ (_v7_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v9_end :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (_v8_induction (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v9_end))))) _v1_start) _v2_end)

theorem remainingWidthExact (_v1_start : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_end :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_start
    _v2_end)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_start (remainingWidth _v1_start _v2_end)) = _v2_end) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v5_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_index _v5_width) → ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_index (remainingWidth _v4_index _v5_width)) =
    _v5_width)) : Prop)) : Prop)) (fun (_v6_end : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_end)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v6_end))) (fun (_v8_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_induction : ((∀ (_v9_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_previous
    _v9_width) → ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_previous (remainingWidth _v8_previous _v9_width)) =
    _v9_width)) : Prop)) : Prop)) => (fun (_v11_end : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v12_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_previous)
    _v12_bound) → ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_previous) (remainingWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_previous) _v12_bound)) = _v12_bound))
    : Prop)) (fun (_v13_nonzero : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_previous) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_previous) (remainingWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_previous)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero _v8_previous
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_previous) _v13_nonzero)))) (fun (_v14_before : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_earlier :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_previous)
    _v14_before) → ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_previous) (remainingWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_previous) _v14_before)) =
    _v14_before)) : Prop)) => (fun (_v16_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_before))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_previous
    (remainingWidth _v8_previous _v14_before))) (fun (_v17_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_previous) (remainingWidth _v8_previous _v14_before)) _v17_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v8_previous (remainingWidth _v8_previous _v14_before))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_before) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_previous
    (remainingWidth _v8_previous _v14_before)) (fun (_v18_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_previous (remainingWidth _v8_previous _v14_before)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_changed))) rfl _v14_before (_v10_induction _v14_before
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v8_previous _v14_before _v16_within))))))) _v11_end))))
    _v1_start) _v2_end _v3_within)

theorem rightHalfDistances (_v1_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_interior : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_index) _v2_length)) (_v4_pastHalf :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_length (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v1_index))) : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (remainingWidth _v1_index _v2_length)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (remainingWidth (remainingWidth _v1_index _v2_length) _v1_index)
    _v2_length) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth (remainingWidth _v1_index _v2_length)
    _v1_index) (remainingWidth _v1_index _v2_length)) = _v1_index) ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    (remainingWidth _v1_index _v2_length)) = _v2_length)))) :=
  (And.intro (bernoulli_cancel_add_right (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (remainingWidth _v1_index _v2_length) _v1_index (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_index) (fun
    (_v5_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth _v1_index _v2_length) _v1_index))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_length (fun (_v6_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_index) _v6_changed)) _v3_interior
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth _v1_index _v2_length) _v1_index) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index (remainingWidth
    _v1_index _v2_length)) (fun (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_length _v7_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index (remainingWidth
    _v1_index _v2_length)) (fun (_v8_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    (remainingWidth _v1_index _v2_length)))) rfl _v2_length (remainingWidthExact _v1_index _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_index (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_index) _v2_length (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_interior)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth _v1_index _v2_length) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v1_index (remainingWidth _v1_index _v2_length))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_index) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_index) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_index))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_index) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_index)) (fun
    (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_index) _v10_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_index) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_index) (fun
    (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_changed))) rfl _v1_index (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v1_index)))))) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (remainingWidth (remainingWidth _v1_index _v2_length) _v1_index)
    _v1_index _v2_length (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth (remainingWidth _v1_index _v2_length) _v1_index)
    (remainingWidth _v1_index _v2_length)) (fun (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (remainingWidth (remainingWidth _v1_index _v2_length) _v1_index)
    _v12_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (remainingWidth (remainingWidth _v1_index
    _v2_length) _v1_index) (remainingWidth _v1_index _v2_length)) _v1_index (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth _v1_index
    _v2_length) (remainingWidth (remainingWidth _v1_index _v2_length) _v1_index)) (fun (_v13_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth (remainingWidth _v1_index _v2_length) _v1_index)
    (remainingWidth _v1_index _v2_length)) _v13_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (remainingWidth
    (remainingWidth _v1_index _v2_length) _v1_index) (remainingWidth _v1_index _v2_length)) _v1_index (remainingWidthExact
    (remainingWidth _v1_index _v2_length) _v1_index (bernoulli_cancel_add_right (remainingWidth _v1_index _v2_length) _v1_index
    _v1_index (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_index (remainingWidth _v1_index _v2_length)) (fun (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v14_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v1_index))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_length (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v15_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v1_index))) _v4_pastHalf
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index (remainingWidth _v1_index _v2_length)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index (remainingWidth
    _v1_index _v2_length)) (fun (_v16_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    (remainingWidth _v1_index _v2_length)))) rfl _v2_length (remainingWidthExact _v1_index _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_index (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_index) _v2_length (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_interior)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth _v1_index _v2_length) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v1_index (remainingWidth _v1_index _v2_length)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_index (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_index) _v2_length (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_interior))
    (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (remainingWidth _v1_index _v2_length) (remainingWidth (remainingWidth _v1_index _v2_length) _v1_index)) (fun (_v17_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth (remainingWidth _v1_index _v2_length) _v1_index)
    (remainingWidth _v1_index _v2_length)) _v17_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (remainingWidth
    (remainingWidth _v1_index _v2_length) _v1_index) (remainingWidth _v1_index _v2_length)) _v1_index (remainingWidthExact
    (remainingWidth _v1_index _v2_length) _v1_index (bernoulli_cancel_add_right (remainingWidth _v1_index _v2_length) _v1_index
    _v1_index (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_index (remainingWidth _v1_index _v2_length)) (fun (_v18_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v18_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v1_index))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_length (fun (_v19_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v19_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v1_index))) _v4_pastHalf
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index (remainingWidth _v1_index _v2_length)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index (remainingWidth
    _v1_index _v2_length)) (fun (_v20_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v20_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    (remainingWidth _v1_index _v2_length)))) rfl _v2_length (remainingWidthExact _v1_index _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_index (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_index) _v2_length (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_interior)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (remainingWidth _v1_index _v2_length) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v1_index (remainingWidth _v1_index _v2_length))))))
    (remainingWidthExact _v1_index _v2_length (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_index) _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_interior)))))

def attachMidpoint (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_childIndex : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_earlierWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_weight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v13_previous : (WrittenRow _v1_steps _v2_rows (normalizedRow _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain
    _v9_childIndex _v8_scale _v10_earlierWeight))) (_v14_result : (WrittenRow (PSigma.fst _v13_previous) (PSigma.fst (PSigma.snd
    _v13_previous)) (normalizedRow _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v11_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v12_weight)))
    : (WrittenRow _v1_steps _v2_rows (normalizedRow _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v11_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v12_weight))
    :=
  (PSigma.mk (PSigma.fst _v14_result) (PSigma.mk (PSigma.fst (PSigma.snd _v14_result)) (PSigma.mk
    (recipeExtensionsComposeWithExactOldOrdinalsAndRowReads _v1_steps _v2_rows (PSigma.fst _v13_previous) (PSigma.fst (PSigma.snd
    _v13_previous)) (PSigma.fst _v14_result) (PSigma.fst (PSigma.snd _v14_result)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v13_previous))) (PSigma.fst (PSigma.snd (PSigma.snd _v14_result)))) (PSigma.snd (PSigma.snd (PSigma.snd _v14_result))))))

theorem regroupRowTotals (_v1_a : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_b :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_c : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_d :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d))
    = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v4_d))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c) _v2_b) _v4_d)
    (fun (_v5_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d)) _v5_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b) _v3_c) _v4_d)
    (fun (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d)) _v6_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b) _v3_c) _v4_d)
    (fun (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v7_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b) _v3_c) _v4_d))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b) _v3_c _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c) _v2_b) _v4_d)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b) _v3_c) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b) _v3_c) _v4_d) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_changed _v4_d))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_a _v3_c) _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.add_right_swap _v1_a _v2_b _v3_c)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c) _v2_b _v4_d))

theorem symmetricRowValues (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_symmetric : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_left _v5_right) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v3_index))) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rowValue _v1_gain _v2_length _v4_left) (rowValue _v1_gain _v2_length _v5_right)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v3_index) (rowValue _v1_gain _v2_length
    _v3_index))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v3_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v3_index))) (fun (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain
    _v2_length _v4_left) (rowValue _v1_gain _v2_length _v5_right)) _v7_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v3_index))) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v4_left) (rowValue _v1_gain _v2_length
    _v5_right)) _v8_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_left
    _v5_right))) (fun (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain
    _v2_length _v4_left) (rowValue _v1_gain _v2_length _v5_right)) _v9_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v4_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v5_right))) (fun (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain
    _v2_length _v4_left) (rowValue _v1_gain _v2_length _v5_right)) _v10_changed)) (regroupRowTotals
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v4_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v5_right))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_left
    _v5_right))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v4_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v5_right)) (fun (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v4_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length)) _v11_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_left _v5_right)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_left _v5_right)) (fun (_v12_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v12_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_left
    _v5_right)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v4_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v5_right))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v4_left _v5_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index
    _v3_index))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_left _v5_right) (fun (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_left _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v13_changed)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v3_index) _v6_symmetric))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v3_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v3_index))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v3_index)) (fun (_v14_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index
    _v3_index))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length)) _v14_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v3_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v3_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v3_index _v3_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v3_index) (rowValue _v1_gain _v2_length
    _v3_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_shuffle (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v3_index)))

theorem combineRowErrors (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_leftWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_rightWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_leftError :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_rightError : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v11_symmetric : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_left _v5_right) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v3_index))) (_v12_leftBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v4_left) _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_leftWeight _v2_length) _v9_leftError))) (_v13_rightBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v5_right) _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightWeight _v2_length) _v10_rightError))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v3_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_leftWeight
    _v8_rightWeight) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError _v10_rightError))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v4_left) _v6_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v5_right) _v6_scale)) (fun (_v14_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v14_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_leftWeight _v8_rightWeight) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError _v10_rightError)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_leftWeight _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightWeight _v2_length))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError _v10_rightError)) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v4_left) _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v5_right)
    _v6_scale)) _v15_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_leftWeight _v2_length) _v9_leftError)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightWeight
    _v2_length) _v10_rightError)) (fun (_v16_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v4_left) _v6_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v5_right) _v6_scale)) _v16_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v4_left) _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_leftWeight _v2_length) _v9_leftError)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v5_right) _v6_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightWeight
    _v2_length) _v10_rightError) _v12_leftBound _v13_rightBound) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_leftWeight _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightWeight _v2_length))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError _v10_rightError)) (regroupRowTotals
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_leftWeight _v2_length) _v9_leftError
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightWeight _v2_length) _v10_rightError))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_leftWeight _v8_rightWeight) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError _v10_rightError)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_leftWeight
    _v8_rightWeight) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError _v10_rightError)) (fun
    (_v17_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v17_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_leftWeight _v8_rightWeight) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError _v10_rightError)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_leftWeight _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_rightWeight _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError _v10_rightError)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_leftWeight _v8_rightWeight) _v2_length) (fun (_v18_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_leftWeight _v8_rightWeight) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError _v10_rightError))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_leftError
    _v10_rightError)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_leftWeight _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightWeight _v2_length))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight _v7_leftWeight _v8_rightWeight _v2_length))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v3_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v19_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v19_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v4_left) _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v5_right)
    _v6_scale)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v4_left) (rowValue _v1_gain _v2_length
    _v5_right)) _v6_scale) (fun (_v20_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v3_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v20_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v3_index) (rowValue _v1_gain _v2_length
    _v3_index)) _v6_scale) (fun (_v21_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v3_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v21_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index) _v6_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index) _v6_scale)) (fun (_v22_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v22_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rowValue _v1_gain _v2_length _v3_index) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_scale _v6_scale)) (fun
    (_v23_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v23_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v24_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index) _v24_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_scale _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two
    _v6_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue
    _v1_gain _v2_length _v3_index) _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length
    _v3_index) _v6_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rowValue _v1_gain _v2_length _v3_index)
    _v6_scale _v6_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rowValue _v1_gain _v2_length _v3_index) (rowValue _v1_gain _v2_length _v3_index)) _v6_scale) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v3_index) (rowValue _v1_gain _v2_length
    _v3_index)) _v6_scale) (fun (_v25_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v25_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v3_index) (rowValue _v1_gain _v2_length
    _v3_index)) _v6_scale))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index) _v6_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v3_index) _v6_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.double_mul (rowValue _v1_gain _v2_length _v3_index) _v6_scale)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain
    _v2_length _v4_left) (rowValue _v1_gain _v2_length _v5_right)) _v6_scale) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain
    _v2_length _v3_index) (rowValue _v1_gain _v2_length _v3_index)) (fun (_v26_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain
    _v2_length _v3_index) (rowValue _v1_gain _v2_length _v3_index)) _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v26_changed _v6_scale))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v4_left)
    (rowValue _v1_gain _v2_length _v5_right)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v4_left) (rowValue _v1_gain _v2_length
    _v5_right)) (fun (_v27_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v27_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue
    _v1_gain _v2_length _v4_left) (rowValue _v1_gain _v2_length _v5_right)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rowValue _v1_gain _v2_length _v3_index) (rowValue _v1_gain _v2_length
    _v3_index)) (symmetricRowValues _v1_gain _v2_length _v3_index _v4_left _v5_right _v11_symmetric))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v4_left) _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v5_right)
    _v6_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight (rowValue _v1_gain _v2_length _v4_left) (rowValue
    _v1_gain _v2_length _v5_right) _v6_scale))))

theorem readLeftBoundary (_v1_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_boundary :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v10_value : (_v8_boundary =
    ((fun (_v9_record : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v9_record) (PSigma.mk _v1_side (PSigma.mk _v2_width (PSigma.mk _v3_numerator _v4_denominator)))))) : (And ((PSigma.fst
    _v8_boundary) = _v1_side) (And ((PSigma.fst (PSigma.snd _v8_boundary)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_width rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) (PSigma.snd (PSigma.snd (PSigma.snd _v8_boundary)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) (PSigma.fst (PSigma.snd (PSigma.snd _v8_boundary))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v11_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v11_record) (PSigma.mk
    _v1_side (PSigma.mk _v2_width (PSigma.mk _v3_numerator _v4_denominator)))) (fun (_v12_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((PSigma.fst
    _v12_changed) = _v1_side) (And ((PSigma.fst (PSigma.snd _v12_changed)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_width rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) (PSigma.snd (PSigma.snd (PSigma.snd _v12_changed)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) (PSigma.fst (PSigma.snd (PSigma.snd _v12_changed)))))))) (And.intro rfl (And.intro rfl (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)
    _v3_numerator)) (fun (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) _v4_denominator) _v13_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale))) (fun (_v14_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)) _v4_denominator) _v14_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) _v4_denominator) (fun (_v15_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) _v4_denominator) _v15_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) (fun (_v16_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) _v4_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_changed _v4_denominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) rfl) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)) _v4_denominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale) _v3_numerator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)) (fun (_v17_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator _v17_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)
    _v3_numerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v3_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) _v3_numerator) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)) _v3_numerator) (fun (_v18_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v18_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)) _v3_numerator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale) _v3_numerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_gain _v7_scale) _v3_numerator))))) _v8_boundary (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v8_boundary (fun (_v19_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v19_changed _v8_boundary)) rfl
    ((fun (_v20_record : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v20_record) (PSigma.mk _v1_side (PSigma.mk _v2_width (PSigma.mk _v3_numerator _v4_denominator)))) _v10_value))

theorem readNormalizedRow (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_weight
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_source : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v12_value : ((_v2_rows _v11_source) = (normalizedRow
    _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v8_index _v9_scale _v10_weight))) : (And ((PSigma.fst (_v2_rows
    _v11_source)) = _v3_side) (And ((PSigma.fst (PSigma.snd (_v2_rows _v11_source))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width _v8_index)) ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_numerator _v10_weight) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows
    _v11_source))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain _v9_scale)) (PSigma.fst (PSigma.snd (PSigma.snd
    (_v2_rows _v11_source)))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (normalizedRow _v3_side
    _v4_width _v5_numerator _v6_denominator _v7_gain _v8_index _v9_scale _v10_weight) (fun (_v13_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((PSigma.fst
    _v13_changed) = _v3_side) (And ((PSigma.fst (PSigma.snd _v13_changed)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_width _v8_index)) ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_numerator _v10_weight) (PSigma.snd (PSigma.snd (PSigma.snd _v13_changed)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain _v9_scale)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v13_changed)))))))) (And.intro rfl (And.intro rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_numerator _v10_weight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain _v9_scale))))) (_v2_rows _v11_source) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v11_source) (fun
    (_v14_changed : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v14_changed (_v2_rows
    _v11_source))) rfl (normalizedRow _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v8_index _v9_scale _v10_weight)
    _v12_value))

theorem symmetricIndices (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_first : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left
    _v4_radius) = _v2_index)) (_v6_second : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_index _v4_radius) = _v3_right))
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v3_right) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_index _v2_index)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v4_radius) _v2_index) (fun (_v7_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v3_right) _v7_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_radius _v2_index)) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v3_right) _v8_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_index _v4_radius)) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v3_right) _v9_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_right (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v3_right) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_left _v10_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_index _v4_radius) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_index _v4_radius) (fun
    (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v11_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_index _v4_radius))) rfl _v3_right _v6_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_radius
    _v2_index)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_index _v4_radius) (fun (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_index _v4_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_left _v12_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_radius _v2_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v2_index _v4_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v4_radius)
    _v2_index) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v4_radius) _v2_index) (fun (_v13_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v4_radius)
    _v2_index))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_radius _v2_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_left _v4_radius _v2_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_index _v2_index) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v4_radius) (fun
    (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v4_radius)
    _v2_index) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v14_changed _v2_index))) rfl _v2_index _v5_first))

theorem appendedMidpointUsesItsTwoExactEarlierRecipeRows (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_newRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v4_positiveFields : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v3_newRow)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v3_newRow))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v3_newRow))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v3_newRow)))))))) (_v5_leftSource
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v6_rightSource : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (_v7_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_firstCoordinateLeft : ((PSigma.fst
    _v3_newRow) = (PSigma.fst (_v2_rows _v5_leftSource)))) (_v9_firstCoordinateRight : ((PSigma.fst _v3_newRow) = (PSigma.fst
    (_v2_rows _v6_rightSource)))) (_v10_positiveRadius : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_radius))
    (_v11_leftDistance : ((PSigma.fst (PSigma.snd _v3_newRow)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (_v2_rows _v5_leftSource))) _v7_radius))) (_v12_rightDistance : ((PSigma.fst (PSigma.snd (_v2_rows
    _v6_rightSource))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd _v3_newRow)) _v7_radius)))
    (_v13_rateBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd _v3_newRow)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_rows _v5_leftSource))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v6_rightSource)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd _v3_newRow)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_rows _v5_leftSource)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v6_rightSource)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v6_rightSource))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v5_leftSource))))))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) :=
  ((fun (_v17_symmetryOfNat : (∀ (_v14_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v15_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v16_equality : (_v14_naturalA = _v15_naturalB)), (_v15_naturalB =
    _v14_naturalA))))) => ((fun (_v23_congruenceOnNat : (∀ (_v18_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v19_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v21_operation : (∀ (_v20_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v22_equality :
    (_v18_naturalA = _v19_naturalB)), ((_v21_operation _v18_naturalA) = (_v21_operation _v19_naturalB))))))) => ((fun
    (_v24_checkedAtDeclarationType :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => _v24_checkedAtDeclarationType) ((fun
    (_v25_expectedProof : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => _v25_expectedProof) (And.intro (And.left (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v26_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v26_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v26_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v26_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v26_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v27_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v27_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))) (And.intro (And.left (And.right
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v28_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v28_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v28_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v28_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v28_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v29_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v29_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))))) (And.intro (And.left (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow
    (fun (_v30_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v30_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v30_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v30_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v30_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v31_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v31_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))) (And.intro (And.right (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow
    (fun (_v32_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v32_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v32_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v32_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v32_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v33_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v33_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))) (@Or.inr (Or
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))) (Or (Exists (fun (_v34_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v34_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v35_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v35_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v36_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v36_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v37_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v37_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_rightEarlier))) (And (Exists (fun
    (_v38_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v38_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier))) _v38_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v38_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier))))))))))))))))) (Exists
    (fun (_v39_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v39_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v39_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v39_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v39_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v39_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))))))))))) (@Or.inr (Exists (fun (_v40_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v40_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v41_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v41_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v42_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v42_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v43_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v43_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier))) (And (Exists (fun
    (_v44_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v44_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))) _v44_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v44_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))))))))))))))))) (Exists
    (fun (_v45_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v45_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))))) (@Or.inr (Exists (fun (_v46_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v46_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v46_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v46_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v46_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v46_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v47_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v47_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v48_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v48_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v48_rightEarlier))) (And (Exists (fun
    (_v49_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v49_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_earlier))) _v49_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v48_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v49_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v48_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v48_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v48_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_earlier))))))))))))))))) (Exists
    (fun (_v50_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v50_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v50_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v50_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v50_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v50_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))))))))) (@Or.inl (Exists (fun (_v51_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v51_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v52_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v52_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v51_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v52_rightEarlier))) (And (Exists (fun
    (_v53_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v53_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v51_earlier))) _v53_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v52_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v53_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v51_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v52_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v51_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v52_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v52_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v51_earlier))))))))))))))))) (Exists
    (fun (_v54_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v54_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v54_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v54_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v54_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v54_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (fun
    (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource))) _v55_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_leftSource)) (fun (_v56_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v56_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v5_leftSource) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource))) (_v23_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_leftSource) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)) (fun (_v57_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v57_arithmeticArgument)) (_v17_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_leftSource)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v17_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) (theNewRecipeOrdinalIsExactlyTheLengthOfTheOldRecipe (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps)))) (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (fun
    (_v58_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource))) _v58_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v6_rightSource)) (fun (_v59_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v59_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v6_rightSource) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource))) (_v23_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v6_rightSource) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)) (fun (_v60_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v60_arithmeticArgument)) (_v17_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v6_rightSource)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v17_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) (theNewRecipeOrdinalIsExactlyTheLengthOfTheOldRecipe (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps)))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v61_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst _v61_pointTransport) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_leftSource) (fun
    (_v62_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst _v3_newRow) = (PSigma.fst _v62_pointTransport))) _v8_firstCoordinateLeft
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)) (fun (_v63_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v63_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)))) rfl (_v2_rows _v5_leftSource)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_leftSource)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v64_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v64_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v65_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst _v65_pointTransport) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v6_rightSource) (fun
    (_v66_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst _v3_newRow) = (PSigma.fst _v66_pointTransport))) _v9_firstCoordinateRight
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)) (fun (_v67_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v67_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)))) rfl (_v2_rows _v6_rightSource)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v6_rightSource)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v68_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v68_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))) (And.intro (Exists.intro _v7_radius
    (And.intro _v10_positiveRadius (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v69_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd _v69_pointTransport)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)))) _v7_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_leftSource) (fun
    (_v70_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd _v3_newRow)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    _v70_pointTransport)) _v7_radius))) _v11_leftDistance
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)) (fun (_v71_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v71_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)))) rfl (_v2_rows _v5_leftSource)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_leftSource)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v72_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v72_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v73_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd _v73_pointTransport)) _v7_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v6_rightSource) (fun
    (_v74_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd _v74_pointTransport)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    _v3_newRow)) _v7_radius))) _v12_rightDistance
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)) (fun (_v75_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v75_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)))) rfl (_v2_rows _v6_rightSource)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v6_rightSource)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v76_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v76_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v77_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd _v77_pointTransport))))
    (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd _v77_pointTransport)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v6_rightSource) (fun
    (_v78_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd _v3_newRow)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v78_pointTransport)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd _v3_newRow)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v78_pointTransport)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    _v78_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_leftSource) (fun
    (_v79_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd _v3_newRow)))) (PSigma.snd
    (PSigma.snd (PSigma.snd _v79_pointTransport)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v6_rightSource)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd _v3_newRow)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v79_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v6_rightSource)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v6_rightSource))))
    (PSigma.snd (PSigma.snd (PSigma.snd _v79_pointTransport)))))))) _v13_rateBound
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)) (fun (_v80_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v80_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_leftSource)))) rfl (_v2_rows _v5_leftSource)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_leftSource)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)) (fun (_v81_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v81_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v6_rightSource)))) rfl (_v2_rows _v6_rightSource)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v6_rightSource)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v82_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v82_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))))))))))))))))))))) (fun (_v83_naturalA
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v84_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v86_operation : (∀ (_v85_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v87_equality : (_v83_naturalA = _v84_naturalB)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v83_naturalA (fun (_v88_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v86_operation _v83_naturalA) = (_v86_operation _v88_rewriteNatural)))
    rfl _v84_naturalB _v87_equality))))))) (fun (_v89_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v90_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v91_equality : (_v89_naturalA = _v90_naturalB))
    => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v89_naturalA (fun (_v92_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v92_rewriteNatural
    _v89_naturalA)) rfl _v90_naturalB _v91_equality)))))

theorem midpointOfEquivalentRates (_v1_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_leftWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_rightWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_leftNumerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_leftDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_rightNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_rightDenominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_leftRate : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v3_leftWeight) _v6_leftDenominator) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale _v5_leftNumerator))) (_v10_rightRate :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v8_rightDenominator) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale _v7_rightNumerator))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator) _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator)))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator) _v8_rightDenominator)
    (fun (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator) _v8_rightDenominator) _v11_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator)
    _v8_rightDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator
    _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))) (fun
    (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator) _v8_rightDenominator) _v12_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator
    _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator)))) (fun
    (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator) _v8_rightDenominator) _v13_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator))
    (fun (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator) _v8_rightDenominator)
    _v14_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator)) _v8_rightDenominator)
    (fun (_v15_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator) _v8_rightDenominator)
    _v15_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator) (fun (_v16_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight))) _v6_leftDenominator) _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_changed _v8_rightDenominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator)
    (fun (_v17_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_changed)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_leftNumerator _v8_rightDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))) (fun (_v18_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator) _v18_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_leftNumerator _v8_rightDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator)) (fun (_v19_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator) _v19_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v3_leftWeight) _v6_leftDenominator) _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator))
    (fun (_v20_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator)
    _v20_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v3_leftWeight) _v6_leftDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v6_leftDenominator)) _v8_rightDenominator) (fun (_v21_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator) _v21_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v3_leftWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator)
    (fun (_v22_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator)
    _v22_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_leftWeight _v4_rightWeight)) (fun (_v23_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_leftWeight _v4_rightWeight)) _v6_leftDenominator) _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v23_changed _v6_leftDenominator) _v8_rightDenominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v3_leftWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add _v1_numerator _v3_leftWeight _v4_rightWeight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v3_leftWeight) _v6_leftDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator)) _v8_rightDenominator)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v3_leftWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight)) _v6_leftDenominator) (fun
    (_v24_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v3_leftWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight)) _v6_leftDenominator)
    _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v24_changed _v8_rightDenominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v3_leftWeight) _v6_leftDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v6_leftDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v3_leftWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v3_leftWeight) _v6_leftDenominator) _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v3_leftWeight) _v6_leftDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v3_leftWeight) _v6_leftDenominator) _v8_rightDenominator) (fun (_v25_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v3_leftWeight) _v6_leftDenominator) _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v25_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator))))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_leftNumerator _v8_rightDenominator)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    _v5_leftNumerator) _v8_rightDenominator) (fun (_v26_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v3_leftWeight) _v6_leftDenominator) _v8_rightDenominator) _v26_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v3_leftWeight) _v6_leftDenominator) (fun (_v27_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v3_leftWeight) _v6_leftDenominator) _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v27_changed _v8_rightDenominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale _v5_leftNumerator) _v9_leftRate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_leftNumerator _v8_rightDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_scale _v5_leftNumerator
    _v8_rightDenominator)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_rightNumerator _v6_leftDenominator))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator)
    (fun (_v28_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_leftNumerator _v8_rightDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_leftNumerator _v8_rightDenominator)) _v28_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale _v7_rightNumerator) _v6_leftDenominator) (fun (_v29_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator)
    _v29_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v8_rightDenominator) _v6_leftDenominator) (fun (_v30_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator)
    _v30_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightDenominator _v6_leftDenominator)) (fun (_v31_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator)
    _v31_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_leftDenominator _v8_rightDenominator)) (fun (_v32_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v6_leftDenominator) _v8_rightDenominator)
    _v32_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numerator _v4_rightWeight) _v6_leftDenominator _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightDenominator _v6_leftDenominator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_leftDenominator
    _v8_rightDenominator) (fun (_v33_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_leftDenominator _v8_rightDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v33_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightDenominator
    _v6_leftDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v6_leftDenominator _v8_rightDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v8_rightDenominator) _v6_leftDenominator)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v8_rightDenominator) _v6_leftDenominator) (fun (_v34_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v34_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v8_rightDenominator) _v6_leftDenominator)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rightDenominator _v6_leftDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v4_rightWeight) _v8_rightDenominator _v6_leftDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale _v7_rightNumerator) _v6_leftDenominator) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v8_rightDenominator) (fun (_v35_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v4_rightWeight) _v8_rightDenominator) _v6_leftDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v35_changed _v6_leftDenominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale _v7_rightNumerator) _v10_rightRate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_rightNumerator _v6_leftDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_scale _v7_rightNumerator
    _v6_leftDenominator)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator
    _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator
    _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))) (fun
    (_v36_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v36_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_rightNumerator _v6_leftDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator
    _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))) (fun
    (_v37_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v37_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator
    _v8_rightDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_scale) (fun (_v38_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftNumerator _v8_rightDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_rightNumerator _v6_leftDenominator))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_scale))))

def writeSingleMidpoint (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_side))
    (_v11_positiveWidth : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width))
    (_v12_positiveNumerator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator))
    (_v13_positiveDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v8_denominator)) (_v14_positiveGain : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain))
    (_v15_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v18_indexRight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v19_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v20_leftWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v21_rightWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v22_positiveScale :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_scale)) (_v23_positiveLeft :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v20_leftWeight)) (_v24_positiveRadius :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v19_radius)) (_v25_firstDistance :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v17_left _v19_radius) = _v16_index)) (_v26_secondDistance :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_index _v19_radius) = _v18_indexRight)) (_v27_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v28_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (_v29_readFirst : (And ((PSigma.fst (_v2_rows _v27_first)) = _v5_side) (And ((PSigma.fst (PSigma.snd (_v2_rows
    _v27_first))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_left))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator
    _v20_leftWeight) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v27_first))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows
    _v27_first))))))))) (_v30_readSecond : (And ((PSigma.fst (_v2_rows _v28_second)) = _v5_side) (And ((PSigma.fst (PSigma.snd
    (_v2_rows _v28_second))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v18_indexRight))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator
    _v21_rightWeight) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v28_second))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows
    _v28_second))))))))) : (WrittenRow _v1_steps _v2_rows (normalizedRow _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain
    _v16_index (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_leftWeight _v21_rightWeight))) :=
  (appendAtKnownLastPosition _v1_steps _v2_rows _v4_valid (fun (_v31_request : Unit) => (normalizedRow _v5_side _v6_width
    _v7_numerator _v8_denominator _v9_gain _v16_index (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_leftWeight
    _v21_rightWeight))) (appendedMidpointUsesItsTwoExactEarlierRecipeRows _v1_steps _v2_rows (normalizedRow _v5_side _v6_width
    _v7_numerator _v8_denominator _v9_gain _v16_index (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_leftWeight
    _v21_rightWeight)) (And.intro _v10_positiveSide (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v16_index) _v11_positiveWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v6_width _v16_index)) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_leftWeight
    _v21_rightWeight) _v12_positiveNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v20_leftWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_leftWeight _v21_rightWeight) _v23_positiveLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v20_leftWeight _v21_rightWeight)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v13_positiveDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v14_positiveGain (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_positiveScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v27_first _v28_second _v19_radius (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (_v2_rows _v27_first)) (fun (_v32_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v32_changed
    (PSigma.fst (_v2_rows _v27_first)))) rfl _v5_side (And.left _v29_readFirst)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (_v2_rows _v28_second)) (fun (_v33_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v33_changed
    (PSigma.fst (_v2_rows _v28_second)))) rfl _v5_side (And.left _v30_readSecond)) _v24_positiveRadius (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_left) _v19_radius) (fun (_v34_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v16_index) _v34_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v17_left _v19_radius)) (fun (_v35_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v16_index) _v35_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_index (fun (_v36_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v16_index) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_width _v36_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v17_left _v19_radius) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v17_left _v19_radius) (fun
    (_v37_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v37_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add _v17_left _v19_radius))) rfl _v16_index _v25_firstDistance))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_left)
    _v19_radius) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_left) _v19_radius) (fun (_v38_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v38_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_left)
    _v19_radius))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v17_left _v19_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v6_width _v17_left _v19_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (_v2_rows _v27_first))) _v19_radius) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_left) (fun
    (_v39_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_left)
    _v19_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v39_changed _v19_radius))) rfl (PSigma.fst (PSigma.snd
    (_v2_rows _v27_first))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd (_v2_rows
    _v27_first))) (fun (_v40_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v40_changed (PSigma.fst (PSigma.snd (_v2_rows _v27_first))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_left) (And.left (And.right _v29_readFirst))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v18_indexRight)
    (fun (_v41_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd (_v2_rows _v28_second))) _v41_changed)) (And.left
    (And.right _v30_readSecond)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v16_index) _v19_radius) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_index _v19_radius)) (fun (_v42_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v18_indexRight) _v42_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v18_indexRight (fun (_v43_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v18_indexRight) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_width _v43_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_index _v19_radius) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_index _v19_radius)
    (fun (_v44_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v44_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_index
    _v19_radius))) rfl _v18_indexRight _v26_secondDistance)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v16_index) _v19_radius) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v16_index) _v19_radius) (fun (_v45_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v45_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v16_index)
    _v19_radius))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_index _v19_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v6_width _v16_index _v19_radius)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    _v15_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v46_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v20_leftWeight _v21_rightWeight))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v27_first))))) (PSigma.snd (PSigma.snd
    (PSigma.snd (_v2_rows _v28_second))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v46_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_rows _v27_first)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v28_second)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v28_second)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_rows _v27_first))))))))) (midpointOfEquivalentRates _v7_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    _v15_scale)) _v20_leftWeight _v21_rightWeight (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v27_first)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_rows _v27_first)))) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v28_second)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_rows _v28_second)))) (And.right (And.right _v29_readFirst)) (And.right (And.right
    _v30_readSecond))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v47_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v47_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v9_gain _v15_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v48_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator _v48_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v9_gain
    _v15_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))

def useLeftBoundary (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_side)) (_v9_positiveWidth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_width)) (_v10_positiveNumerator :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_numerator)) (_v11_positiveDenominator :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_denominator)) (_v12_positiveGain :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_gain)) (_v13_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v15_index
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_childIndex : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v17_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v18_positiveScale :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_scale)) (_v19_positiveRadius :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_radius)) (_v20_leftDistance :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v17_radius) =
    _v15_index)) (_v21_rightDistance : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v15_index _v17_radius) =
    _v16_childIndex)) (_v22_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v24_leftBoundary : ((_v2_rows _v22_left) = ((fun
    (_v23_record : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v23_record)
    (PSigma.mk _v3_side (PSigma.mk _v4_width (PSigma.mk _v5_numerator _v6_denominator)))))) (_v25_previous : (DeferredRowSample
    _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v13_length _v16_childIndex _v14_scale)) :
    (DeferredRowSample _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v13_length _v15_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v14_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) :=
  ((fun (_v26_record : (DeferredRowSample _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v13_length
    _v15_index (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v14_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    _v26_record) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_gain _v14_scale) (PSigma.fst _v25_previous)) (PSigma.mk (fun (_v27_request : Unit) => ((fun (_v28_previousRow :
    (WrittenRow _v1_steps _v2_rows (normalizedRow _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v16_childIndex
    _v14_scale (PSigma.fst _v25_previous)))) => (attachMidpoint _v1_steps _v2_rows _v3_side _v4_width _v5_numerator
    _v6_denominator _v7_gain _v14_scale _v16_childIndex (PSigma.fst _v25_previous) _v15_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain _v14_scale)
    (PSigma.fst _v25_previous)) _v28_previousRow (writeSingleMidpoint (PSigma.fst _v28_previousRow) (PSigma.fst (PSigma.snd
    _v28_previousRow)) (And.left (PSigma.snd (PSigma.snd (PSigma.snd _v28_previousRow)))) _v3_side _v4_width _v5_numerator
    _v6_denominator _v7_gain _v8_positiveSide _v9_positiveWidth _v10_positiveNumerator _v11_positiveDenominator _v12_positiveGain
    _v14_scale _v15_index rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v16_childIndex _v17_radius
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain _v14_scale) (PSigma.fst _v25_previous) _v18_positiveScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_gain (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_scale _v12_positiveGain _v18_positiveScale) _v19_positiveRadius
    _v20_leftDistance _v21_rightDistance ((PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd _v28_previousRow)))) _v22_left)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (PSigma.fst _v28_previousRow)) (readLeftBoundary _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v13_length
    _v14_scale ((PSigma.fst (PSigma.snd _v28_previousRow)) ((PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd _v28_previousRow))))
    _v22_left)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows
    _v22_left) (fun (_v29_changed : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow)
    => (@Eq rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((PSigma.fst (PSigma.snd
    _v28_previousRow)) ((PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd _v28_previousRow)))) _v22_left)) _v29_changed))
    ((And.right (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd _v28_previousRow))))) _v22_left) ((fun (_v30_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v30_record) (PSigma.mk
    _v3_side (PSigma.mk _v4_width (PSigma.mk _v5_numerator _v6_denominator)))) _v24_leftBoundary)) (readNormalizedRow (PSigma.fst
    _v28_previousRow) (PSigma.fst (PSigma.snd _v28_previousRow)) _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain
    _v16_childIndex _v14_scale (PSigma.fst _v25_previous)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (PSigma.fst _v28_previousRow)) (And.right (PSigma.snd (PSigma.snd (PSigma.snd _v28_previousRow)))))))) ((PSigma.fst
    (PSigma.snd _v25_previous)) Unit.unit))) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain _v14_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain _v14_scale) (PSigma.fst _v25_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_gain (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_scale _v12_positiveGain _v18_positiveScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_gain _v14_scale) (PSigma.fst _v25_previous))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain)
    _v13_length)) (fun (_v31_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v7_gain
    _v13_length _v15_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v14_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain _v14_scale) (PSigma.fst _v25_previous)) _v13_length)
    _v31_changed))) (combineRowErrors _v7_gain _v13_length _v15_index rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v16_childIndex _v14_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain _v14_scale) (PSigma.fst _v25_previous)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain) _v13_length) (symmetricIndices
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v15_index _v16_childIndex _v17_radius _v20_leftDistance
    _v21_rightDistance) (boundAtLeftBoundary _v7_gain _v13_length _v14_scale) (And.right (PSigma.snd (PSigma.snd _v25_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain)
    _v13_length) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain) _v13_length)))))))

theorem readRightBoundary (_v1_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_boundary :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v10_value : (_v8_boundary =
    ((fun (_v9_record : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v9_record) (PSigma.mk _v1_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width _v6_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator) _v4_denominator)))))) : (And ((PSigma.fst
    _v8_boundary) = _v1_side) (And ((PSigma.fst (PSigma.snd _v8_boundary)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_width _v6_length)) ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_gain)
    _v7_scale)) (PSigma.snd (PSigma.snd (PSigma.snd _v8_boundary)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) (PSigma.fst (PSigma.snd (PSigma.snd _v8_boundary))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v11_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v11_record) (PSigma.mk
    _v1_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width _v6_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator) _v4_denominator)))) (fun (_v12_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((PSigma.fst
    _v12_changed) = _v1_side) (And ((PSigma.fst (PSigma.snd _v12_changed)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_width _v6_length)) ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_gain)
    _v7_scale)) (PSigma.snd (PSigma.snd (PSigma.snd _v12_changed)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) (PSigma.fst (PSigma.snd (PSigma.snd _v12_changed)))))))) (And.intro rfl (And.intro rfl (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator))) (fun (_v13_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_gain)
    _v7_scale)) _v4_denominator) _v13_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_gain _v7_scale))) (fun (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_gain) _v7_scale)) _v4_denominator) _v14_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)) _v4_denominator) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_gain)
    _v7_scale)) _v4_denominator) _v15_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_gain) _v7_scale)) (fun (_v16_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_gain)
    _v7_scale)) _v4_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_changed _v4_denominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)) (rightBoundaryRescaling _v3_numerator _v5_gain
    _v7_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)) _v4_denominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v3_numerator))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_gain _v7_scale)) (fun (_v17_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_denominator _v17_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v3_numerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain
    _v7_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)) (fun (_v18_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v18_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v3_numerator)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_gain _v7_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator)))))) _v8_boundary (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v8_boundary (fun (_v19_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v19_changed _v8_boundary)) rfl
    ((fun (_v20_record : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v20_record) (PSigma.mk _v1_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width _v6_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_numerator) _v4_denominator)))) _v10_value))

def useRightBoundary (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_side)) (_v9_positiveWidth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_width)) (_v10_positiveNumerator :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_numerator)) (_v11_positiveDenominator :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_denominator)) (_v12_positiveGain :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_gain)) (_v13_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v15_index
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_childIndex : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v17_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v18_positiveScale :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_scale)) (_v19_positiveRadius :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_radius)) (_v20_leftDistance :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_childIndex _v17_radius) = _v15_index)) (_v21_rightDistance :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v15_index _v17_radius) = _v13_length)) (_v22_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v24_rightBoundary : ((_v2_rows _v22_right) = ((fun (_v23_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v23_record) (PSigma.mk
    _v3_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width _v13_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_numerator) _v6_denominator)))))) (_v25_previous :
    (DeferredRowSample _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v13_length _v16_childIndex
    _v14_scale)) : (DeferredRowSample _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v13_length
    _v15_index (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v14_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) :=
  ((fun (_v26_record : (DeferredRowSample _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v13_length
    _v15_index (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v14_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    _v26_record) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst _v25_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain)
    _v14_scale)) (PSigma.mk (fun (_v27_request : Unit) => ((fun (_v28_previousRow : (WrittenRow _v1_steps _v2_rows (normalizedRow
    _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v16_childIndex _v14_scale (PSigma.fst _v25_previous)))) =>
    (attachMidpoint _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v14_scale _v16_childIndex
    (PSigma.fst _v25_previous) _v15_index (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst _v25_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain)
    _v14_scale)) _v28_previousRow (writeSingleMidpoint (PSigma.fst _v28_previousRow) (PSigma.fst (PSigma.snd _v28_previousRow))
    (And.left (PSigma.snd (PSigma.snd (PSigma.snd _v28_previousRow)))) _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain
    _v8_positiveSide _v9_positiveWidth _v10_positiveNumerator _v11_positiveDenominator _v12_positiveGain _v14_scale _v15_index
    _v16_childIndex _v13_length _v17_radius (PSigma.fst _v25_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain) _v14_scale) _v18_positiveScale (And.left (PSigma.snd
    (PSigma.snd _v25_previous))) _v19_positiveRadius _v20_leftDistance _v21_rightDistance
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (PSigma.fst _v28_previousRow)) ((PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd _v28_previousRow)))) _v22_right)
    (readNormalizedRow (PSigma.fst _v28_previousRow) (PSigma.fst (PSigma.snd _v28_previousRow)) _v3_side _v4_width _v5_numerator
    _v6_denominator _v7_gain _v16_childIndex _v14_scale (PSigma.fst _v25_previous)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (PSigma.fst _v28_previousRow)) (And.right (PSigma.snd (PSigma.snd (PSigma.snd _v28_previousRow))))) (readRightBoundary
    _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v13_length _v14_scale ((PSigma.fst (PSigma.snd _v28_previousRow))
    ((PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd _v28_previousRow)))) _v22_right)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v22_right) (fun
    (_v29_changed : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((PSigma.fst (PSigma.snd
    _v28_previousRow)) ((PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd _v28_previousRow)))) _v22_right)) _v29_changed))
    ((And.right (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd _v28_previousRow))))) _v22_right) ((fun (_v30_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v30_record) (PSigma.mk
    _v3_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width _v13_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_numerator) _v6_denominator)))) _v24_rightBoundary)))))
    ((PSigma.fst (PSigma.snd _v25_previous)) Unit.unit))) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v25_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst _v25_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain)
    _v14_scale)) (And.left (PSigma.snd (PSigma.snd _v25_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (PSigma.fst _v25_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain)
    _v14_scale))) (combineRowErrors _v7_gain _v13_length _v15_index _v16_childIndex _v13_length _v14_scale (PSigma.fst
    _v25_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain)
    _v14_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain)
    _v13_length) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (symmetricIndices _v16_childIndex _v15_index _v13_length
    _v17_radius _v20_leftDistance _v21_rightDistance) (And.right (PSigma.snd (PSigma.snd _v25_previous))) (boundAtRightBoundary
    _v7_gain _v13_length _v14_scale))))))

def sampleByMidpoints (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_side))
    (_v11_positiveWidth : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width))
    (_v12_positiveNumerator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator))
    (_v13_positiveDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v8_denominator)) (_v14_positiveGain : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain))
    (_v15_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v17_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (_v19_leftBoundary : ((_v2_rows _v16_left) = ((fun (_v18_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v18_record) (PSigma.mk
    _v5_side (PSigma.mk _v6_width (PSigma.mk _v7_numerator _v8_denominator)))))) (_v21_rightBoundary : ((_v2_rows _v17_right) =
    ((fun (_v20_record : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v20_record) (PSigma.mk _v5_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v15_length)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_numerator) _v8_denominator)))))) (_v22_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v23_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v24_within
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v23_index _v15_length)) : (DeferredRowSample _v1_steps _v2_rows
    _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v15_length _v23_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_depth)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v25_remaining :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v26_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v27_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v26_index _v15_length)), (DeferredRowSample _v1_steps
    _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v15_length _v26_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v25_remaining))))) (fun (_v28_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v28_index _v15_length)) => (initialRowSample _v1_steps _v2_rows _v4_valid
    _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v10_positiveSide _v11_positiveWidth _v12_positiveNumerator
    _v13_positiveDenominator _v14_positiveGain _v15_length _v28_index _v16_left _v19_leftBoundary _v29_within))) (fun (_v30_level
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v33_earlier : (∀ (_v31_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v32_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v31_index _v15_length)), (DeferredRowSample _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain
    _v15_length _v31_index (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v30_level))))) => (fun (_v34_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v35_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v34_index _v15_length)) => (xmlSumElim% ((fun (_v36_atZero : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v34_index
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v37_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (DeferredRowSample _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v15_length _v37_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_level)))) (exactLeftSample _v1_steps _v2_rows _v4_valid _v5_side
    _v6_width _v7_numerator _v8_denominator _v9_gain _v10_positiveSide _v11_positiveWidth _v12_positiveNumerator
    _v13_positiveDenominator _v14_positiveGain _v15_length (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_level))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_level) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v16_left
    _v19_leftBoundary) _v34_index (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v34_index (fun (_v38_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v38_changed
    _v34_index)) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq _v34_index _v36_atZero))))) ((fun (_v39_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v34_index)) =>
    (xmlSumElim% ((fun (_v40_atEnd : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v15_length _v34_index)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_length (fun (_v41_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (DeferredRowSample _v1_steps _v2_rows _v5_side _v6_width _v7_numerator
    _v8_denominator _v9_gain _v15_length _v41_changed (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_level))))
    (exactRightSample _v1_steps _v2_rows _v4_valid _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v10_positiveSide
    _v11_positiveWidth _v12_positiveNumerator _v13_positiveDenominator _v14_positiveGain _v15_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_level))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_level) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v17_right
    _v21_rightBoundary) _v34_index (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v34_index (fun (_v42_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v42_changed
    _v34_index)) rfl _v15_length (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm _v34_index _v15_length _v35_within
    _v40_atEnd))))) ((fun (_v43_interior : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v34_index _v15_length)) =>
    (xmlSumElim% ((fun (_v44_low : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_index _v34_index) _v15_length)) => (useLeftBoundary _v1_steps _v2_rows
    _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v10_positiveSide _v11_positiveWidth _v12_positiveNumerator
    _v13_positiveDenominator _v14_positiveGain _v15_length (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v30_level) _v34_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_index _v34_index) _v34_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v30_level
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v39_positive (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    _v34_index) rfl _v16_left _v19_leftBoundary (_v33_earlier (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_index
    _v34_index) _v44_low)))) ((fun (_v45_high : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v15_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_index _v34_index))) => (useRightBoundary _v1_steps _v2_rows _v5_side
    _v6_width _v7_numerator _v8_denominator _v9_gain _v10_positiveSide _v11_positiveWidth _v12_positiveNumerator
    _v13_positiveDenominator _v14_positiveGain _v15_length (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v30_level) _v34_index (remainingWidth (remainingWidth _v34_index
    _v15_length) _v34_index) (remainingWidth _v34_index _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v30_level (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (And.left
    (rightHalfDistances _v34_index _v15_length _v43_interior (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v15_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v34_index _v34_index) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v15_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v45_high)))
    (And.left (And.right (And.right (rightHalfDistances _v34_index _v15_length _v43_interior
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v15_length (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_index _v34_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v15_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v45_high)))))
    (And.right (And.right (And.right (rightHalfDistances _v34_index _v15_length _v43_interior
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v15_length (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_index _v34_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v15_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v45_high)))))
    _v17_right _v21_rightBoundary (_v33_earlier (remainingWidth (remainingWidth _v34_index _v15_length) _v34_index) (And.left
    (And.right (rightHalfDistances _v34_index _v15_length _v43_interior (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    _v15_length (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_index _v34_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v15_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v45_high)))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_index _v34_index) _v15_length)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare _v15_length _v34_index)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare _v34_index
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v22_depth) _v23_index _v24_within)

theorem advanceWeight (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_weight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_displacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_bonus :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_positiveLength : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_length))
    (_v9_covered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_bonus _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v6_displacement))) (_v10_enough : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride) _v3_scale))) (_v11_precise :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v6_displacement) _v3_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_weight _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) _v2_length)))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v3_scale) _v4_weight) :=
  (bernoulli_cancel_positive_right (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v3_scale) _v4_weight _v2_length _v8_positiveLength
    (bernoulli_cancel_add_right (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v3_scale) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_weight _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v3_scale) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v6_displacement) _v3_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_weight _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v3_scale) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v3_scale) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride) _v3_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v6_displacement) _v3_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v3_scale) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v3_scale) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride) _v3_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v3_scale) _v2_length)) _v10_enough) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v2_length) _v3_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride) _v3_scale)) (fun (_v12_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v12_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v6_displacement) _v3_scale))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride))
    _v3_scale) (fun (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v13_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue
    _v1_gain _v2_length _v6_displacement) _v3_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride))
    (rowValue _v1_gain _v2_length _v6_displacement) _v3_scale (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_bonus _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride)))
    (fun (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v14_changed (rowValue _v1_gain _v2_length _v6_displacement))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_bonus _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v6_displacement)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain
    _v2_length)) _v9_covered) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride))
    (fun (_v15_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride))))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_bonus _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride)))
    (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_bonus _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_bonus _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v2_length) (fun (_v16_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_bonus _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight _v1_gain _v7_bonus _v2_length))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_bonus _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v2_length) _v3_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride) _v3_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride)
    _v3_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v3_scale) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride) _v3_scale)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v2_length) _v3_scale) (fun (_v17_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v2_length) _v3_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride) _v3_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v17_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_stride)
    _v3_scale)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v3_scale) _v2_length) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_scale _v2_length)) (fun (_v18_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v2_length) _v3_scale) _v18_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_length _v3_scale)) (fun (_v19_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v2_length) _v3_scale) _v19_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v2_length _v3_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_gain _v7_bonus) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale _v2_length)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_length _v3_scale) (fun
    (_v20_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_length _v3_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v20_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v2_length _v3_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v3_scale) _v2_length) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v3_scale) _v2_length) (fun (_v21_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v21_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus)
    _v3_scale) _v2_length))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_scale _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_gain _v7_bonus) _v3_scale _v2_length)))))) _v11_precise)))

theorem intervalGainDenominator (_v1_interval : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_stride :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_interval _v2_stride)) _v2_stride) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval)) _v2_stride)) :=
  (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_interval
    _v2_stride)) _v2_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval)
    _v2_stride) _v2_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval)) _v2_stride) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_interval
    _v2_stride)) (fun (_v3_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_interval
    _v2_stride)) _v2_stride) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_changed _v2_stride))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval) _v2_stride) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval)
    _v2_stride) (fun (_v4_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval)
    _v2_stride))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_interval _v2_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval
    _v2_stride))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval)) _v2_stride) (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval)) _v2_stride))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval) _v2_stride) _v2_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval) _v2_stride)))

theorem intervalScaleBounds (_v1_interval : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_stride :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_distance : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_length (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_interval _v2_stride))) (_v7_enough : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval))) _v1_interval)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) _v4_scale))) : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_length)
    _v2_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval)) _v2_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval))) _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_distance
    _v2_stride)) _v4_scale))) :=
  (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_interval _v2_stride)) _v2_stride) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_length) _v2_stride) _v8_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_interval
    _v2_stride)) _v2_stride _v2_stride (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_interval _v2_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v6_within)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v2_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval)) _v2_stride) (intervalGainDenominator _v1_interval
    _v2_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) _v4_scale) _v2_stride) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval))) _v3_length) _v9_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval))) _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval))) _v1_interval) _v2_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance)
    _v4_scale) _v2_stride) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_interval _v2_stride)) (fun (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval))) _v3_length) _v10_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval))) _v3_length (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_interval _v2_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval)))) _v6_within)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval))) _v1_interval) _v2_stride) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval))) _v1_interval) _v2_stride) (fun (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval))) _v1_interval) _v2_stride))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_interval _v2_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_interval))) _v1_interval _v2_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_interval))) _v1_interval)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) _v4_scale) _v2_stride _v7_enough))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_distance
    _v2_stride)) _v4_scale) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) _v4_scale) _v2_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance)
    _v2_stride) _v4_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_distance
    _v2_stride)) _v4_scale) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_stride _v4_scale)) (fun (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) _v4_scale) _v2_stride) _v12_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_scale _v2_stride)) (fun (_v13_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance)
    _v4_scale) _v2_stride) _v13_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance)
    _v4_scale _v2_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_stride _v4_scale)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_scale _v2_stride) (fun (_v14_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_scale _v2_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) _v14_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_stride _v4_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v4_scale _v2_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance)
    _v2_stride) _v4_scale) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance)
    _v2_stride) _v4_scale) (fun (_v15_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) _v2_stride) _v4_scale))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_stride _v4_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance)
    _v2_stride _v4_scale))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) _v2_stride) (fun (_v16_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance) _v2_stride) _v4_scale) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_changed _v4_scale))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_distance _v2_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_distance
    _v2_stride)))))

theorem advanceRateFromWeight (_v1_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_increment
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_weight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_scale
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_enough : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    _v6_scale) _v5_weight)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v1_numerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain
    _v6_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)) _v2_denominator)) :=
  (boundRewritten (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v1_numerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain
    _v6_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)) _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v6_scale)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v3_gain)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v1_numerator) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    _v1_numerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v6_scale))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v6_scale))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain
    _v4_increment)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_gain _v4_increment) _v1_numerator)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v5_weight)) _v2_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)
    _v2_denominator) _v3_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numerator _v5_weight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v3_gain)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)) _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight) _v3_gain) _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight) _v2_denominator) _v3_gain) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v5_weight)) _v2_denominator) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_changed _v2_denominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)
    _v3_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v3_gain (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numerator _v5_weight))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v3_gain)) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight) _v3_gain) _v2_denominator) _v10_changed))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gain _v2_denominator)) (fun (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)
    _v3_gain) _v2_denominator) _v11_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight) _v3_gain _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v3_gain)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v2_denominator)
    (fun (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gain _v2_denominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numerator _v5_weight) _v12_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v3_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v3_gain _v2_denominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight) _v2_denominator) _v3_gain) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)
    _v2_denominator) _v3_gain) (fun (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight)
    _v2_denominator) _v3_gain))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_denominator _v3_gain)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v5_weight) _v2_denominator _v3_gain))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v5_weight) _v2_denominator _v3_gain)) (multiplyRateBounds _v1_numerator _v2_denominator _v1_numerator _v2_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v3_gain _v5_weight
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v2_denominator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    _v6_scale) _v3_gain) (fun (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v14_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_weight
    _v3_gain))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v6_scale) _v5_weight _v3_gain _v7_enough)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v6_scale)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gain _v6_scale)) (fun (_v15_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gain _v6_scale)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v6_scale) _v3_gain) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v6_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    _v3_gain) _v6_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v6_scale) _v3_gain) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    _v3_gain) _v6_scale) (fun (_v16_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    _v3_gain) _v6_scale))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_gain _v4_increment) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v6_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain
    _v4_increment) _v3_gain _v6_scale)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale _v3_gain)) (fun (_v17_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v3_gain) _v6_scale) _v17_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_gain _v6_scale)) (fun (_v18_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    _v3_gain) _v6_scale) _v18_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v3_gain _v6_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale _v3_gain)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v6_scale) (fun
    (_v19_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_gain _v6_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v19_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale _v3_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v3_gain _v6_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment) _v6_scale) _v3_gain) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    _v6_scale) _v3_gain) (fun (_v20_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v20_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain _v4_increment)
    _v6_scale) _v3_gain))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_gain _v4_increment) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_scale _v3_gain))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_gain
    _v4_increment) _v6_scale _v3_gain))))))))

def takePaidIntervalSample (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_distance : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_bonus :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_sample
    : (RowSample _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index)) _v8_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride) _v12_scale)) (_v14_paid :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index))
    _v11_bonus) _v12_scale) (PSigma.fst _v13_sample))) : (AxisAdvance _v1_steps _v2_rows _v3_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance
    _v9_stride)) _v5_numerator _v6_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index))
    _v11_bonus) :=
  ((fun (_v15_record : (AxisAdvance _v1_steps _v2_rows _v3_side (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride)) _v5_numerator _v6_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index)) _v11_bonus)) => _v15_record) (PSigma.mk (PSigma.fst
    (PSigma.fst (PSigma.snd _v13_sample))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.fst (PSigma.snd _v13_sample)))) (PSigma.mk
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd _v13_sample))))) (PSigma.mk (normalizedRow _v3_side _v4_width
    _v5_numerator _v6_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride) _v12_scale (PSigma.fst _v13_sample)) (And.intro
    (And.left (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd _v13_sample)))))) (And.intro (And.right (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd _v13_sample)))))) (And.intro rfl (And.intro rfl (advanceRateFromWeight
    _v5_numerator _v6_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index))
    _v11_bonus (PSigma.fst _v13_sample) _v12_scale _v14_paid))))))))))

def takeIntervalSample (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_distance : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_bonus :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v13_positiveStride : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride))) (_v14_margin :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v8_length)
    _v9_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index))
    _v9_stride)) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_bonus _v8_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance
    _v9_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride)))) : Prop)) (_v15_inside :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance
    _v9_stride) _v8_length)) (_v16_limited : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_index _v9_stride))) (_v17_scaleLarge :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index)))
    _v7_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_distance) _v12_scale))) (_v18_sample : (RowSample _v1_steps
    _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index))
    _v8_length (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride) _v12_scale)) : (AxisAdvance _v1_steps
    _v2_rows _v3_side (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride)) _v5_numerator _v6_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index)) _v11_bonus) :=
  (takePaidIntervalSample _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator _v7_index _v8_length _v9_stride
    _v10_distance _v11_bonus _v12_scale _v18_sample (advanceWeight (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index))
    _v8_length _v12_scale (PSigma.fst _v18_sample) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride) _v11_bonus
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance
    _v9_stride) _v8_length _v13_positiveStride _v15_inside) (_v14_margin (And.left (intervalScaleBounds _v7_index _v9_stride
    _v8_length _v12_scale _v10_distance _v16_limited _v17_scaleLarge))) (And.right (intervalScaleBounds _v7_index _v9_stride
    _v8_length _v12_scale _v10_distance _v16_limited _v17_scaleLarge)) (And.right (PSigma.snd (PSigma.snd _v18_sample)))))

def interpolateAcrossInterval (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v11_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_distance :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_bonus : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v14_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_side))
    (_v15_positiveWidth : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width))
    (_v16_positiveNumerator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator))
    (_v17_positiveDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v8_denominator)) (_v18_positiveStride : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride))) (_v19_positiveDistance :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance)) (_v20_margin :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v10_length)
    _v11_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))
    _v11_stride)) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_bonus _v10_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance
    _v11_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride)))) : Prop)) (_v21_inside :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance
    _v11_stride) _v10_length)) (_v22_limited : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_index _v11_stride))) (_v23_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v24_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (_v26_original : ((_v2_rows _v23_left) = ((fun (_v25_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v25_record) (PSigma.mk
    _v5_side (PSigma.mk _v6_width (PSigma.mk _v7_numerator _v8_denominator)))))) (_v28_rightRead : ((_v2_rows _v24_right) = ((fun
    (_v27_record : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v27_record)
    (PSigma.mk _v5_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v10_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_numerator) _v8_denominator)))))) : (AxisAdvance _v1_steps
    _v2_rows _v5_side (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride)) _v7_numerator _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)) _v13_bonus) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v29_fuel : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v30_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v31_covered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)))
    _v9_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v30_depth
    _v29_fuel))))), (AxisAdvance _v1_steps _v2_rows _v5_side (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride)) _v7_numerator _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)) _v13_bonus)))) (fun (_v32_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v33_covered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v32_depth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => ((fun (_v34_trial : (DeferredRowSample _v1_steps _v2_rows
    _v5_side _v6_width _v7_numerator _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))
    _v10_length (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v32_depth)))
    => (takeIntervalSample _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator _v9_index _v10_length _v11_stride
    _v12_distance _v13_bonus (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v32_depth) _v18_positiveStride _v20_margin _v21_inside _v22_limited
    _v33_covered ((fun (_v35_output : (RowSample _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)) _v10_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v32_depth))) => _v35_output) (PSigma.mk (PSigma.fst _v34_trial)
    (PSigma.mk ((PSigma.fst (PSigma.snd _v34_trial)) Unit.unit) (PSigma.snd (PSigma.snd _v34_trial))))))) (sampleByMidpoints
    _v1_steps _v2_rows _v4_valid _v5_side _v6_width _v7_numerator _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)) _v14_positiveSide _v15_positiveWidth
    _v16_positiveNumerator _v17_positiveDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v10_length _v23_left _v24_right _v26_original
    _v28_rightRead _v32_depth (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride) _v21_inside)))) (fun
    (_v36_remaining : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v39_continue : (∀ (_v37_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v38_covered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v37_depth
    _v36_remaining))))), (AxisAdvance _v1_steps _v2_rows _v5_side (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride)) _v7_numerator _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)) _v13_bonus)))) => (fun (_v40_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v41_covered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_depth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v36_remaining)))))) => ((fun (_v42_trial : (DeferredRowSample
    _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))
    _v10_length (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_depth)))
    => (xmlSumElim% ((fun (_v43_yes : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)) _v13_bonus)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_depth))
    (PSigma.fst _v42_trial))) => (takePaidIntervalSample _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator
    _v9_index _v10_length _v11_stride _v12_distance _v13_bonus (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_depth) ((fun (_v44_output : (RowSample _v1_steps _v2_rows
    _v5_side _v6_width _v7_numerator _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))
    _v10_length (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_depth)))
    => _v44_output) (PSigma.mk (PSigma.fst _v42_trial) (PSigma.mk ((PSigma.fst (PSigma.snd _v42_trial)) Unit.unit) (PSigma.snd
    (PSigma.snd _v42_trial))))) _v43_yes))) ((fun (_v45_no : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (PSigma.fst
    _v42_trial) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)) _v13_bonus)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_depth))))
    => (_v39_continue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_depth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_depth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v36_remaining)) (fun (_v46_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v46_changed)))) _v41_covered
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_depth)
    _v36_remaining) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_depth) _v36_remaining) (fun (_v47_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_depth)
    _v36_remaining))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v40_depth _v36_remaining)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v40_depth _v36_remaining))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))
    _v13_bonus) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_depth))
    (PSigma.fst _v42_trial))))) (sampleByMidpoints _v1_steps _v2_rows _v4_valid _v5_side _v6_width _v7_numerator _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)) _v14_positiveSide _v15_positiveWidth
    _v16_positiveNumerator _v17_positiveDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v10_length _v23_left _v24_right _v26_original
    _v28_rightRead _v40_depth (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride) _v21_inside))))))
    (PSigma.fst (interpolationDepth (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)))
    _v9_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v19_positiveDistance))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst
    (interpolationDepth (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v19_positiveDistance))) (fun (_v48_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v48_changed)))) (PSigma.snd (interpolationDepth
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v19_positiveDistance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    (interpolationDepth (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v19_positiveDistance)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst (interpolationDepth
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v19_positiveDistance)))) (fun (_v49_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v49_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    (interpolationDepth (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v19_positiveDistance)))))) rfl (PSigma.fst (interpolationDepth
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v19_positiveDistance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (PSigma.fst (interpolationDepth
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))) _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v19_positiveDistance)))))))

def joinIntervalToTripling (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_distance : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_bonus :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v21_tripled : (PSigma (fun (_v12_newSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v13_newRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSteps))) => (PSigma (fun (_v17_embedding : (PSigma (fun
    (_v14_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v15_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSteps) (_v14_embedding _v15_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v15_ordinal))) : Prop) ((∀ (_v16_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v13_newRows (_v14_embedding _v16_old)) = (_v2_rows
    _v16_old))) : Prop))))) => (PSigma (fun (_v18_latest :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((∀ (_v19_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSteps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v12_newSteps _v13_newRows
    _v19_position)) : Prop) (And ((_v13_newRows
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v12_newSteps)) = _v18_latest) (_v18_latest = ((fun (_v20_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v20_record) (PSigma.mk
    _v3_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width _v8_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_numerator) _v6_denominator)))))))))))))))) (_v22_increased :
    (AxisAdvance (PSigma.fst _v21_tripled) (PSigma.fst (PSigma.snd _v21_tripled)) _v3_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance
    _v9_stride)) _v5_numerator _v6_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index))
    _v11_bonus)) : (AxisAdvance _v1_steps _v2_rows _v3_side (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride)) _v5_numerator _v6_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index)) _v11_bonus) :=
  (PSigma.mk (PSigma.fst _v22_increased) (PSigma.mk (PSigma.fst (PSigma.snd _v22_increased)) (PSigma.mk
    (recipeExtensionsComposeWithExactOldOrdinalsAndRowReads _v1_steps _v2_rows (PSigma.fst _v21_tripled) (PSigma.fst (PSigma.snd
    _v21_tripled)) (PSigma.fst _v22_increased) (PSigma.fst (PSigma.snd _v22_increased)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v21_tripled))) (PSigma.fst (PSigma.snd (PSigma.snd _v22_increased)))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd _v22_increased)))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v22_increased))))))))

def interpolateTripledInterval (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_distance : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_bonus :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_side))
    (_v13_positiveWidth : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_width))
    (_v14_positiveNumerator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_numerator))
    (_v15_positiveDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v6_denominator)) (_v16_positiveStride : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride))) (_v17_positiveDistance :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v10_distance)) (_v18_margin :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v8_length)
    _v9_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index))
    _v9_stride)) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_bonus _v8_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance
    _v9_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride)))) : Prop)) (_v19_inside :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance
    _v9_stride) _v8_length)) (_v20_limited : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_index _v9_stride))) (_v21_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v23_original : ((_v2_rows _v21_left) = ((fun (_v22_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v22_record) (PSigma.mk
    _v3_side (PSigma.mk _v4_width (PSigma.mk _v5_numerator _v6_denominator)))))) (_v33_tripled : (PSigma (fun (_v24_newSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v25_newRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v24_newSteps))) => (PSigma (fun (_v29_embedding : (PSigma (fun
    (_v26_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v24_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v27_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v24_newSteps) (_v26_embedding _v27_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v27_ordinal))) : Prop) ((∀ (_v28_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v25_newRows (_v26_embedding _v28_old)) = (_v2_rows
    _v28_old))) : Prop))))) => (PSigma (fun (_v30_latest :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((∀ (_v31_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v24_newSteps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v24_newSteps _v25_newRows
    _v31_position)) : Prop) (And ((_v25_newRows
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v24_newSteps)) = _v30_latest) (_v30_latest = ((fun (_v32_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v32_record) (PSigma.mk
    _v3_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width _v8_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_numerator) _v6_denominator)))))))))))))))) : (AxisAdvance
    _v1_steps _v2_rows _v3_side (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_distance _v9_stride)) _v5_numerator _v6_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_index)) _v11_bonus) :=
  (joinIntervalToTripling _v1_steps _v2_rows _v3_side _v4_width _v5_numerator _v6_denominator _v7_index _v8_length _v9_stride
    _v10_distance _v11_bonus _v33_tripled (interpolateAcrossInterval (PSigma.fst _v33_tripled) (PSigma.fst (PSigma.snd
    _v33_tripled)) (And.left (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v33_tripled))))) _v3_side _v4_width _v5_numerator
    _v6_denominator _v7_index _v8_length _v9_stride _v10_distance _v11_bonus _v12_positiveSide _v13_positiveWidth
    _v14_positiveNumerator _v15_positiveDenominator _v16_positiveStride _v17_positiveDistance _v18_margin _v19_inside _v20_limited
    ((PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd _v33_tripled)))) _v21_left)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (PSigma.fst _v33_tripled)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v21_left) (fun
    (_v34_changed : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((PSigma.fst (PSigma.snd
    _v33_tripled)) ((PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd _v33_tripled)))) _v21_left)) _v34_changed)) ((And.right
    (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd _v33_tripled))))) _v21_left) ((fun (_v35_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v35_record) (PSigma.mk
    _v3_side (PSigma.mk _v4_width (PSigma.mk _v5_numerator _v6_denominator)))) _v23_original) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd _v33_tripled)))) (fun (_v36_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((PSigma.fst (PSigma.snd
    _v33_tripled))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (PSigma.fst _v33_tripled))) _v36_changed)) (And.left (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v33_tripled)))))) ((fun (_v37_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v37_record) (PSigma.mk
    _v3_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_width _v8_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_numerator) _v6_denominator)))) (And.right (And.right (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v33_tripled)))))))))

def advanceAcrossInterval (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v11_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_distance :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_bonus : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v14_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_side))
    (_v15_positiveWidth : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width))
    (_v16_positiveNumerator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator))
    (_v17_positiveDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v8_denominator)) (_v18_positiveStride : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride))) (_v19_positiveDistance :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_distance)) (_v20_margin :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v10_length)
    _v11_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))
    _v11_stride)) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_bonus _v10_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance
    _v11_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance _v11_stride)))) : Prop)) (_v21_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v23_original : ((_v2_rows _v21_left) = ((fun (_v22_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v22_record) (PSigma.mk
    _v5_side (PSigma.mk _v6_width (PSigma.mk _v7_numerator _v8_denominator)))))) (_v24_interval : (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width
    _v10_length)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_width)
    _v5_side)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v12_distance _v11_stride) _v10_length) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_index _v11_stride))))) : (AxisAdvance _v1_steps _v2_rows _v5_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_distance
    _v11_stride)) _v7_numerator _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_index))
    _v13_bonus) :=
  (interpolateTripledInterval _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator _v9_index _v10_length
    _v11_stride _v12_distance _v13_bonus _v14_positiveSide _v15_positiveWidth _v16_positiveNumerator _v17_positiveDenominator
    _v18_positiveStride _v19_positiveDistance _v20_margin (And.left (And.right _v24_interval)) (And.right (And.right
    _v24_interval)) _v21_left _v23_original (appendTheTripledRowWithItsExactNewRate _v1_steps _v2_rows _v4_valid _v21_left
    _v5_side _v6_width _v7_numerator _v8_denominator _v23_original (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width
    _v10_length) (And.left _v24_interval) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v10_length) _v15_positiveWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v6_width _v10_length))))

theorem nextDiagonalDenominator (_v1_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_distance :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance))) :=
  (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance))) (fun (_v3_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_distance)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance))) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_distance))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance)) (fun (_v4_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v4_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_distance))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_distance))
    (fun (_v5_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_distance))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    _v5_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_distance)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))) _v2_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_distance)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))) _v2_distance) (fun (_v6_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))
    _v2_distance))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_distance))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_distance))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_distance)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (fun (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_distance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_distance)) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (fun (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance))))

theorem splitCombinedGain (_v1_bottom : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_middle :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_top : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_initialNum
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_initialDen : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_finalNum : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_finalDen :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_charged : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v4_initialNum)
    _v7_finalDen) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom
    _v6_finalNum) _v5_initialDen))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v4_initialNum)) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v6_finalNum)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v5_initialDen))) :=
  (boundRewritten (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v4_initialNum)) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v6_finalNum)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v5_initialDen))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v4_initialNum) _v7_finalDen))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum) _v5_initialDen)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v4_initialNum)) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v4_initialNum)) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v4_initialNum) _v7_finalDen)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v4_initialNum)) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v3_top) _v4_initialNum) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v4_initialNum)) _v7_finalDen) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v4_initialNum)) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v2_middle) _v4_initialNum) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v3_top) _v4_initialNum) _v7_finalDen) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v4_initialNum)) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle
    _v4_initialNum)) _v7_finalDen) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_changed _v7_finalDen))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v2_middle)
    _v4_initialNum) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v2_middle) _v4_initialNum) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v2_middle)
    _v4_initialNum))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v4_initialNum))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_top _v2_middle _v4_initialNum))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v2_middle) _v4_initialNum) (fun (_v11_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v2_middle)
    _v4_initialNum) _v7_finalDen) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_changed _v7_finalDen))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v3_top)
    _v4_initialNum) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_top _v2_middle) (fun (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v2_middle) _v4_initialNum)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_changed _v4_initialNum))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v3_top) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v3_top _v2_middle)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v3_top)
    _v4_initialNum) (fun (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v3_top) _v4_initialNum) _v7_finalDen) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_changed _v7_finalDen))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top
    _v4_initialNum)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_middle _v3_top _v4_initialNum)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_middle (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top
    _v4_initialNum) _v7_finalDen)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_bottom _v5_initialDen)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom
    _v6_finalNum)) _v5_initialDen) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum)
    _v5_initialDen)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_bottom _v5_initialDen)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum)
    _v2_middle) _v5_initialDen) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom
    _v6_finalNum)) _v5_initialDen) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_bottom _v5_initialDen)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_middle _v5_initialDen)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum)
    _v2_middle) _v5_initialDen) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_bottom _v5_initialDen)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_finalNum _v1_bottom) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_middle _v5_initialDen)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_middle _v5_initialDen)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_bottom _v5_initialDen)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_finalNum _v2_middle) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_bottom _v5_initialDen)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_finalNum _v1_bottom) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_middle _v5_initialDen)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v6_finalNum) (fun (_v14_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_bottom _v5_initialDen)) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v14_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v5_initialDen)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_finalNum _v2_middle)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_middle _v6_finalNum)) (exchangeMiddleFactors _v6_finalNum
    _v2_middle _v1_bottom _v5_initialDen)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_finalNum _v1_bottom) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_finalNum _v1_bottom) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_middle _v5_initialDen)) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle _v5_initialDen)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v6_finalNum _v1_bottom))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum)
    _v2_middle) _v5_initialDen) (fun (_v16_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum)
    _v2_middle) _v5_initialDen))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_middle _v5_initialDen)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum) _v2_middle _v5_initialDen))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum) _v2_middle) (fun (_v17_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum)
    _v2_middle) _v5_initialDen) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v17_changed _v5_initialDen))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_middle (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom
    _v6_finalNum)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_bottom _v6_finalNum) _v2_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom _v6_finalNum) _v5_initialDen))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono _v2_middle _v2_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_top _v4_initialNum)
    _v7_finalDen) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_bottom
    _v6_finalNum) _v5_initialDen) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v2_middle) _v8_charged))

theorem combinedGainAfterDiagonal (_v1_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_distance :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_following : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_initialNum : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_initialDen :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_finalNum : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_finalDen : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_charged :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following))) _v4_initialNum) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance))) _v6_finalNum) _v5_initialDen))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_following))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance)))) _v4_initialNum)) _v7_finalDen) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance)))) _v6_finalNum) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance))) _v5_initialDen))) :=
  (splitCombinedGain (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_following)) _v4_initialNum _v5_initialDen _v6_finalNum
    _v7_finalDen (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following))) _v4_initialNum) _v7_finalDen) (fun
    (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v9_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance))) _v6_finalNum) _v5_initialDen)))
    _v8_charged (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)) _v4_initialNum) _v7_finalDen) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following))) _v4_initialNum) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following))) _v4_initialNum) _v7_finalDen)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_changed _v7_finalDen))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_following)) _v4_initialNum) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following))) (fun (_v11_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following))) _v4_initialNum)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_changed _v4_initialNum))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_following)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following)) (fun (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) _v12_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance _v3_following)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)) (fun (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_following)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (fun (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v14_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_following)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance)))) (fun (_v15_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_changed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_distance)) (nextDiagonalDenominator _v1_index _v2_distance))))))))

def attachCombinedAdvance (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_distance : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_numerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_following : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_firstAdvance : (AxisAdvance _v1_steps _v2_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_distance _v5_stride)) _v6_numerator _v7_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_index))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v4_distance))) (_v19_swapped : (PSigma (fun (_v10_newSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v11_newRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_newSteps))) => (PSigma (fun (_v15_embedding : (PSigma (fun
    (_v12_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v9_firstAdvance)))) => (And ((∀ (_v13_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v9_firstAdvance)))),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_newSteps)
    (_v12_embedding _v13_ordinal)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v9_firstAdvance)) _v13_ordinal))) : Prop) ((∀ (_v14_old :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v9_firstAdvance)))), ((_v11_newRows (_v12_embedding _v14_old)) = ((PSigma.fst (PSigma.snd _v9_firstAdvance)) _v14_old))) :
    Prop))))) => (PSigma (fun (_v16_latest :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((∀ (_v17_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_newSteps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v10_newSteps _v11_newRows
    _v17_position)) : Prop) (And ((_v11_newRows
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v10_newSteps)) = _v16_latest) (_v16_latest = ((fun (_v18_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v18_record) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v9_firstAdvance))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v9_firstAdvance))))))))))))))))))))))) (_v20_secondAdvance : (AxisAdvance (PSigma.fst
    _v19_swapped) (PSigma.fst (PSigma.snd _v19_swapped)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_distance _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_distance _v8_following) _v5_stride)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v9_firstAdvance))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v9_firstAdvance))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_index)
    _v4_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_distance _v8_following)))) : (AxisAdvance _v1_steps _v2_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance)
    _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance) _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_following _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v9_firstAdvance)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_index) _v4_distance))) (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v9_firstAdvance))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v8_following)) :=
  ((fun (_v21_record : (AxisAdvance _v1_steps _v2_rows (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance) _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance) _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_following _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v9_firstAdvance)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_index) _v4_distance))) (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v9_firstAdvance))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v8_following))) => _v21_record) (PSigma.mk (PSigma.fst
    _v20_secondAdvance) (PSigma.mk (PSigma.fst (PSigma.snd _v20_secondAdvance)) (PSigma.mk
    (recipeExtensionsComposeWithExactOldOrdinalsAndRowReads _v1_steps _v2_rows (PSigma.fst _v19_swapped) (PSigma.fst (PSigma.snd
    _v19_swapped)) (PSigma.fst _v20_secondAdvance) (PSigma.fst (PSigma.snd _v20_secondAdvance))
    (recipeExtensionsComposeWithExactOldOrdinalsAndRowReads _v1_steps _v2_rows (PSigma.fst _v9_firstAdvance) (PSigma.fst
    (PSigma.snd _v9_firstAdvance)) (PSigma.fst _v19_swapped) (PSigma.fst (PSigma.snd _v19_swapped)) (PSigma.fst (PSigma.snd
    (PSigma.snd _v9_firstAdvance))) (PSigma.fst (PSigma.snd (PSigma.snd _v19_swapped)))) (PSigma.fst (PSigma.snd (PSigma.snd
    _v20_secondAdvance)))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v20_secondAdvance)))) (And.intro (And.left
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v20_secondAdvance))))) (And.intro (And.left (And.right (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v20_secondAdvance)))))) (And.intro (chainEqualities (PSigma.fst (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd _v20_secondAdvance))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_distance _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_index _v4_distance) _v5_stride) (And.left (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v20_secondAdvance))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance)
    _v5_stride) (fun (_v22_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance) _v5_stride))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight _v3_index _v4_distance _v5_stride))) (And.intro (chainEqualities
    (PSigma.fst (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v20_secondAdvance))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_distance
    _v8_following) _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance)
    _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_following _v5_stride)) (And.left (And.right (And.right
    (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v20_secondAdvance)))))))) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_distance
    _v8_following) _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_following _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance) _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_following _v5_stride)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_distance
    _v8_following) _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_following _v5_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_following _v5_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_distance
    _v8_following) _v5_stride) (fun (_v23_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_distance
    _v8_following) _v5_stride)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) _v23_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_following _v5_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight _v4_distance _v8_following _v5_stride)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_following _v5_stride)) (fun (_v24_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_following _v5_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_following _v5_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_distance _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_following _v5_stride)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_distance _v5_stride)) (fun (_v25_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_distance _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_following _v5_stride)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v25_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_following
    _v5_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_index _v4_distance) _v5_stride) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance)
    _v5_stride) (fun (_v26_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index _v4_distance) _v5_stride))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_index _v5_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_distance _v5_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight _v3_index _v4_distance _v5_stride))))) (combinedGainAfterDiagonal
    _v3_index _v4_distance _v8_following (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v9_firstAdvance))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v9_firstAdvance))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v20_secondAdvance))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v20_secondAdvance))))))) (And.right (And.right (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v20_secondAdvance))))))))))))))))))

theorem firstTriplingCoversStride (_v1_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_stride :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_positiveIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_index))
    (_v4_positiveStride : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_stride)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v2_stride))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_stride) (fun
    (_v5_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v2_stride)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v2_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_index _v2_stride)) (fun (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_stride)
    _v6_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v2_stride)) _v2_stride (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v2_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v2_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_stride
    _v3_positiveIndex _v4_positiveStride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_stride) (fun (_v7_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v2_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_index _v2_stride _v3_positiveIndex) _v2_stride
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v2_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v2_stride)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v2_stride)) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v2_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v2_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v2_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v2_stride))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_stride) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_stride) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_stride) (fun
    (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_stride)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_changed))) rfl _v2_stride
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v2_stride))))

theorem triplingInterval (_v1_firstSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_interval : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_tripling : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width _v4_upper) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_width)
    _v1_firstSide))) (_v7_fits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_stride) _v4_upper)) (_v8_contained :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_upper _v5_interval)) : (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_width) _v1_firstSide)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_stride (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper)
    _v5_interval))) :=
  (And.intro (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width _v4_upper) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_width) _v1_firstSide) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper)) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width _v9_changed))) rfl _v4_upper
    (positiveWidthsAreTheirSuccessorOfPredecessor _v4_upper (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_stride) _v4_upper
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_stride
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_stride)) _v7_fits))) _v6_tripling) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v3_stride (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v4_upper) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_upper (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_stride) _v10_changed)) _v7_fits
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper)) (fun (_v11_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper)))) rfl
    _v4_upper (positiveWidthsAreTheirSuccessorOfPredecessor _v4_upper (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_stride) _v4_upper
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_stride
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_stride)) _v7_fits)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_upper)
    _v4_upper _v5_interval (thePredecessorDoesNotExceedItsNaturalArgument _v4_upper) _v8_contained)))

theorem diagonalJumpIntervals (_v1_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_distance :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_positiveDistance : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_distance))
    (_v5_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_distance _v1_index)) (_v6_positiveStride :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_stride)) : (And (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_index _v3_stride))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride)))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_distance _v3_stride)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride))))) :=
  (And.intro (triplingInterval (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_distance _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_index _v3_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride) (fun (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride) _v7_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)) _v8_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride))) (fun (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) _v9_changed)) (firstTriplingCoversStride
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_stride
    _v4_positiveDistance _v6_positiveStride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v10_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    _v2_distance _v1_index _v3_stride _v5_within))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v3_stride) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v3_stride) (fun (_v11_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index _v3_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v3_stride))) (triplingInterval
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride))) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_distance _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_distance _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_distance _v3_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride) (fun (_v12_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v3_stride)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) _v12_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_distance _v3_stride)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance _v3_stride) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride) (fun (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index _v3_stride)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (fun (_v14_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_distance _v3_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride))) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v15_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_index _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_index _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (fun (_v16_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)) _v16_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_distance _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride))) (fun (_v17_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) _v17_changed)) (firstTriplingCoversStride
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_stride
    _v4_positiveDistance _v6_positiveStride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (fun (_v18_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v18_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    _v2_distance _v1_index _v3_stride _v5_within))) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v3_stride) (fun (_v19_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v19_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v3_stride))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance _v3_stride) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v3_stride) (fun (_v20_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance _v3_stride)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_distance
    _v3_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index
    _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index _v3_stride)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v3_stride))))

theorem intervalMargin (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_coverage : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length)
    _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v3_stride))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v3_stride)) :=
  (boundRewritten (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length) _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v3_stride)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length) _v3_stride)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_length) (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_stride)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length)
    _v3_stride)) (fun (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length)
    _v3_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length) _v3_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain
    _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length)
    _v3_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v3_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_coverage))

theorem multiStrideMargin (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_stride :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_coverage : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_length) _v4_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v4_stride))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_count) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride))) :=
  (boundRewritten (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_count) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count _v4_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v4_stride)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_count) _v2_length) (fun (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_count) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count _v4_stride))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_length)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_count) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_length)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_count) (fun (_v7_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_count) _v2_length) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_changed _v2_length))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_count)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_length))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v4_stride)) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v4_stride)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v4_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain))
    _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)) _v4_stride) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain))
    _v4_stride))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v4_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v4_stride)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain))
    _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v3_count) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)) (fun
    (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)) _v4_stride) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_changed _v4_stride))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v3_count)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v3_count _v4_stride)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride))) (fun (_v11_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v4_stride)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride))) (fun (_v12_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v12_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v4_stride)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono _v3_count _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_count) (intervalMargin _v1_gain _v2_length _v4_stride
    _v5_coverage)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add
    _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count _v4_stride))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride))
    (fun (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v2_length)) _v13_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    _v4_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_stride)
    (fun (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_stride)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_stride)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_count)
    _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count _v4_stride)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_stride) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_changed _v4_stride))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_count)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v3_count (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_count
    _v4_stride))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath

end
