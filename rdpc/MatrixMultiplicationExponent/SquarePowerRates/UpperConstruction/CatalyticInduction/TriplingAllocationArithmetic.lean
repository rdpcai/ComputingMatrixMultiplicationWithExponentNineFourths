import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic

def natSelector (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_whenEqual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_whenDifferent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (xmlSumElim% ((fun (_v5_equal : (_v1_left = _v2_right)) => _v3_whenEqual)) ((fun (_v6_unequal : (((_v1_left = _v2_right) →
    False) : Prop)) => _v4_whenDifferent)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_left
    _v2_right)))

theorem natSelector_constant (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((natSelector _v1_left _v2_right _v3_value _v3_value) = _v3_value) :=
  (xmlSumRec% ((fun (_v6_decision : (rdpc.MatrixMultiplicationExponent.FiniteData.EqualityDecision
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_left _v2_right)) => ((xmlSumElim% ((fun (_v7_equal : (_v1_left =
    _v2_right)) => _v3_value)) ((fun (_v8_unequal : (((_v1_left = _v2_right) → False) : Prop)) => _v3_value)) (_v6_decision)) =
    _v3_value))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_left _v2_right)) ((fun (_v4_equal :
    (_v1_left = _v2_right)) => rfl)) ((fun (_v5_unequal : (((_v1_left = _v2_right) → False) : Prop)) => rfl)))

theorem natSelector_different (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_whenEqual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_whenDifferent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_different : (((_v1_left = _v2_right) → False) :
    Prop)) : ((natSelector _v1_left _v2_right _v3_whenEqual _v4_whenDifferent) = _v4_whenDifferent) :=
  (xmlSumRec% ((fun (_v8_decision : (rdpc.MatrixMultiplicationExponent.FiniteData.EqualityDecision
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_left _v2_right)) => ((xmlSumElim% ((fun (_v9_equal : (_v1_left =
    _v2_right)) => _v3_whenEqual)) ((fun (_v10_unequal : (((_v1_left = _v2_right) → False) : Prop)) => _v4_whenDifferent))
    (_v8_decision)) = _v4_whenDifferent))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_left _v2_right))
    ((fun (_v6_equal : (_v1_left = _v2_right)) => (@False.elim (_v3_whenEqual = _v4_whenDifferent) (_v5_different _v6_equal))))
    ((fun (_v7_unequal : (((_v1_left = _v2_right) → False) : Prop)) => rfl)))

theorem natSelector_equal (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_whenEqual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_whenDifferent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_equality : (_v1_left = _v2_right)) : ((natSelector
    _v1_left _v2_right _v3_whenEqual _v4_whenDifferent) = _v3_whenEqual) :=
  (xmlSumRec% ((fun (_v8_decision : (rdpc.MatrixMultiplicationExponent.FiniteData.EqualityDecision
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_left _v2_right)) => ((xmlSumElim% ((fun (_v9_equal : (_v1_left =
    _v2_right)) => _v3_whenEqual)) ((fun (_v10_unequal : (((_v1_left = _v2_right) → False) : Prop)) => _v4_whenDifferent))
    (_v8_decision)) = _v3_whenEqual))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_left _v2_right))
    ((fun (_v6_equal : (_v1_left = _v2_right)) => rfl)) ((fun (_v7_unequal : (((_v1_left = _v2_right) → False) : Prop)) =>
    (@False.elim (_v4_whenDifferent = _v3_whenEqual) (_v7_unequal _v5_equality)))))

theorem erasure_pointwise_restore (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v4_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v5_index))) _v4_index) ((fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v6_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) = (_v3_weights _v4_index)) :=
  (xmlSumElim% ((fun (_v7_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_weights _v2_selected) (fun (_v8_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v9_index))) _v4_index) ((fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) _v8_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v2_selected)) (fun (_v11_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v12_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v12_index))) _v4_index) ((fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v13_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) _v11_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) (fun (_v15_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v16_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v16_index))) _v4_index) ((fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v17_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) _v15_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v18_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v18_index))) _v4_index) (fun (_v19_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v20_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v20_index))) _v4_index) ((fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v21_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v19_endpoint ((fun (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v22_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector_equal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v4_index) _v7_equal))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights
    _v2_selected)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v23_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index) (fun (_v24_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v25_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v24_endpoint))) rfl (_v3_weights _v2_selected) (natSelector_equal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_equal))) (_v3_weights _v2_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (_v3_weights _v2_selected))) (_v3_weights _v4_index) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_weights _v4_index) (fun (_v26_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_endpoint
    (_v3_weights _v4_index))) rfl (_v3_weights _v2_selected) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound) _v4_index (fun (_v27_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_weights _v4_index) (_v3_weights _v27_endpoint))) rfl _v2_selected
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_bound _v4_index _v2_selected _v7_equal)))))) ((fun
    (_v28_different : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)) → False) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_weights _v4_index)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v29_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v30_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v30_index))) _v4_index) ((fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) _v29_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_weights _v4_index)
    ((fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v32_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) (fun (_v33_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v34_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v34_index))) _v4_index) ((fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v35_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) _v33_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v36_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v36_index))) _v4_index) (fun (_v37_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v38_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v38_index))) _v4_index) ((fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v39_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v37_endpoint ((fun (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v40_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)))) rfl (_v3_weights _v4_index) (natSelector_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v4_index) _v28_different))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_weights _v4_index)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v41_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index) (fun (_v42_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_weights _v4_index) ((fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v43_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v3_weights _v4_index) _v42_endpoint))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v28_different))) (_v3_weights _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (_v3_weights _v4_index)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v4_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected))))

theorem add_four_reorder (_v1_a : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_b :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_c : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_d :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d))
    = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v4_d))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v4_d))) (fun
    (_v5_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d)) _v5_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v2_b) _v4_d)) (fun
    (_v6_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d)) _v6_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v3_c) _v4_d)) (fun
    (_v7_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d)) _v7_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d))) (fun
    (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d)) _v8_endpoint))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_a _v2_b (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c
    _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v3_c) _v4_d)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d)) (fun (_v9_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a
    _v9_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b
    _v3_c) _v4_d) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v3_c) _v4_d) (fun (_v10_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v3_c) _v4_d))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v4_d))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v2_b _v3_c _v4_d))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v2_b) _v4_d)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v3_c) (fun
    (_v11_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v3_c) _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_endpoint _v4_d)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v2_b
    _v3_c))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v4_d))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v2_b) _v4_d) (fun
    (_v12_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c _v2_b) _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a
    _v12_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_b _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v3_c _v2_b _v4_d)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v4_d)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v4_d)) (fun (_v13_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v4_d)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_c (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b _v4_d)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_a _v3_c (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b
    _v4_d))))

theorem sum_pointwise_add (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v3_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v4_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_left
    _v4_index) (_v3_right _v4_index)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v2_left) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_bound _v3_right))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v6_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v5_length)), ((∀ (_v7_rightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_length)), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v5_length (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v6_leftValues _v8_index) (_v7_rightValues _v8_index)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_length
    _v6_leftValues) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_length _v7_rightValues)))) : Prop)) : Prop)) (fun
    (_v9_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v10_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl)) (fun (_v11_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_induction : ((∀ (_v12_leftValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_previous)), ((∀
    (_v13_rightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v11_previous)), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v12_leftValues _v14_index) (_v13_rightValues _v14_index)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous _v12_leftValues)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous _v13_rightValues)))) : Prop)) : Prop)) => (fun
    (_v16_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous))) => (fun (_v17_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v18_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v18_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v19_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v19_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_leftValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_rightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))) (fun
    (_v20_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v22_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_leftValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v22_tailIndex)))
    _v21_index) ((fun (_v23_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v23_tailIndex))) _v21_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_leftValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_rightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))) _v20_endpoint))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous
    (fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v25_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_leftValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v25_tailIndex)))
    _v24_index) ((fun (_v26_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v26_tailIndex))) _v24_index)))) (fun (_v27_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v29_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_leftValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v29_tailIndex)))
    _v28_index) ((fun (_v30_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v30_tailIndex))) _v28_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v16_leftValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_rightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v27_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v16_leftValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun
    (_v31_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v31_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v32_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v32_tailIndex))))) (_v15_induction (fun (_v33_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v33_tailIndex))) (fun (_v34_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v34_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v35_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v35_tailIndex)))) (_v16_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v36_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v36_tailIndex)))) (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))) (add_four_reorder
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v37_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v11_previous (fun (_v38_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v38_tailIndex)))) (_v16_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (_v17_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))))))) _v1_bound) _v2_left _v3_right)

theorem sum_pointwise_equal (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v3_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound))
    (_v5_pointwise : ((∀ (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)), ((_v2_left _v4_index) =
    (_v3_right _v4_index))) : Prop)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v2_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v3_right)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v7_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v6_length)), ((∀ (_v8_rightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_length)), ((∀ (_v10_agreement : ((∀ (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_length)), ((_v7_leftValues _v9_index) = (_v8_rightValues _v9_index))) :
    Prop)), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_length _v7_leftValues) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_length _v8_rightValues))) : Prop)) : Prop)) : Prop)) (fun
    (_v11_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v14_agreement : ((∀ (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v11_leftValues
    _v13_index) = (_v12_rightValues _v13_index))) : Prop)) => rfl))) (fun (_v15_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_induction : ((∀ (_v16_leftValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_previous)), ((∀
    (_v17_rightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v15_previous)), ((∀ (_v19_agreement : ((∀ (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)),
    ((_v16_leftValues _v18_index) = (_v17_rightValues _v18_index))) : Prop)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous _v16_leftValues) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous _v17_rightValues))) : Prop)) : Prop)) : Prop)) => (fun
    (_v21_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))) => (fun (_v22_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))) => (fun (_v24_agreement : ((∀ (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))),
    ((_v21_leftValues _v23_index) = (_v22_rightValues _v23_index))) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun (_v25_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v25_tailIndex)))) (_v21_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) (fun (_v26_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun
    (_v27_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v27_tailIndex)))) (_v21_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) _v26_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun
    (_v28_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v28_tailIndex)))) (fun (_v29_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun
    (_v30_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v30_tailIndex)))) (_v21_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v29_endpoint (_v21_leftValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v31_tailIndex)))) (_v20_induction (fun (_v32_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v32_tailIndex))) (fun (_v33_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v33_tailIndex))) (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v24_agreement
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v34_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun
    (_v35_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v35_tailIndex)))) (_v22_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v21_leftValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previous)) (fun (_v36_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v37_tailIndex)))) (_v21_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun (_v38_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v38_tailIndex)))) _v36_endpoint))) rfl
    (_v22_rightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous)) (_v24_agreement
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))))))))) _v1_bound) _v2_left _v3_right _v5_pointwise)

theorem natSelector_successors (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_whenEqual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_whenDifferent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_right) _v3_whenEqual _v4_whenDifferent) = (natSelector _v1_left _v2_right _v3_whenEqual _v4_whenDifferent)) :=
  (xmlSumElim% ((fun (_v5_equal : (_v1_left = _v2_right)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_whenEqual (fun (_v6_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_right) _v3_whenEqual _v4_whenDifferent) _v6_endpoint))
    (natSelector_equal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_right) _v3_whenEqual _v4_whenDifferent (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_left (fun (_v7_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_endpoint))) rfl _v2_right _v5_equal)) (natSelector _v1_left
    _v2_right _v3_whenEqual _v4_whenDifferent) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (natSelector _v1_left
    _v2_right _v3_whenEqual _v4_whenDifferent) (fun (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_endpoint (natSelector _v1_left _v2_right _v3_whenEqual
    _v4_whenDifferent))) rfl _v3_whenEqual (natSelector_equal _v1_left _v2_right _v3_whenEqual _v4_whenDifferent _v5_equal)))))
    ((fun (_v9_unequal : (((_v1_left = _v2_right) → False) : Prop)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v4_whenDifferent (fun (_v10_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_right) _v3_whenEqual _v4_whenDifferent) _v10_endpoint))
    (natSelector_different (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_right) _v3_whenEqual _v4_whenDifferent (fun (_v11_successorEquality
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_left) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_right))) => (_v9_unequal (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_injective _v1_left _v2_right
    _v11_successorEquality)))) (natSelector _v1_left _v2_right _v3_whenEqual _v4_whenDifferent) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (natSelector _v1_left _v2_right _v3_whenEqual _v4_whenDifferent) (fun
    (_v12_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v12_endpoint (natSelector _v1_left _v2_right _v3_whenEqual _v4_whenDifferent))) rfl _v4_whenDifferent (natSelector_different
    _v1_left _v2_right _v3_whenEqual _v4_whenDifferent _v9_unequal)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_left _v2_right)))

theorem sum_zero_array (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v2_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v3_length (fun (_v4_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl (fun (_v5_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_induction :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_previous (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_previous)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_previous (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_previous)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (fun (_v9_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_previous (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_previous)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_endpoint
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v7_induction))) _v1_bound)

theorem sum_singleton (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v4_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) _v3_value
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v3_value) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)) => ((∀ (_v7_weight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_length (fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_length _v8_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_length _v6_position) _v7_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v7_weight)) : Prop)) (fun (_v9_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_weight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_weight) (fun (_v11_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous) (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previous))) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous) _v12_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previous)) _v10_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v11_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v13_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previous (fun
    (_v14_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => ((fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previous) _v15_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previous)) _v10_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previous _v14_tailIndex)))) (natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previous (fun
    (_v16_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => ((fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previous) _v17_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previous)) _v10_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previous _v16_tailIndex)))) (fun (_v18_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previous (fun
    (_v19_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => ((fun (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previous) _v20_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previous)) _v10_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previous _v19_tailIndex)))) (natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_endpoint
    (natSelector rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v10_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previous (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (fun (_v22_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previous (fun
    (_v23_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => ((fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previous) _v24_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previous)) _v10_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previous _v23_tailIndex)))) _v22_endpoint)) (sum_pointwise_equal
    _v9_previous (fun (_v25_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => ((fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previous) _v26_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previous)) _v10_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previous _v25_tailIndex))) (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (fun (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => (natSelector_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v28_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v29_equality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v28_index)) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v9_previous _v28_index) _v29_equality))))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (sum_zero_array
    _v9_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v10_weight) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v30_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v30_endpoint))) rfl
    _v10_weight (natSelector_equal rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rfl)))
    _v10_weight (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v10_weight)))) (fun (_v31_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v32_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v31_previous)) => (fun (_v35_induction : ((∀ (_v33_weight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v31_previous (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_previous)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v34_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position) _v33_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v33_weight)) : Prop)) => (fun (_v36_weight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v36_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v37_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v31_previous (fun
    (_v38_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_previous)) => ((fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v31_previous) _v39_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v31_previous _v32_position)) _v36_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v31_previous _v38_tailIndex)))) (natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position)) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v37_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v36_weight (natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position)) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v40_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v31_previous (fun
    (_v41_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_previous)) => ((fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v31_previous) _v42_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v31_previous _v32_position)) _v36_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v31_previous _v41_tailIndex)))) (natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position)) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v31_previous (fun
    (_v43_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_previous)) => ((fun (_v44_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v31_previous) _v44_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v31_previous _v32_position)) _v36_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v31_previous _v43_tailIndex)))) (fun (_v45_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v31_previous (fun
    (_v46_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_previous)) => ((fun (_v47_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v31_previous) _v47_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v31_previous _v32_position)) _v36_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v31_previous _v46_tailIndex)))) (natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position)) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v45_endpoint
    (natSelector rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position)) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl _v36_weight (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v31_previous (fun
    (_v48_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_previous)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v48_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v49_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v31_previous (fun (_v50_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_previous)) => ((fun (_v51_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v31_previous) _v51_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v31_previous _v32_position)) _v36_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v31_previous _v50_tailIndex)))) _v49_endpoint)) (sum_pointwise_equal
    _v31_previous (fun (_v52_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_previous)) => ((fun (_v53_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous))) =>
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v31_previous) _v53_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v31_previous _v32_position)) _v36_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v31_previous _v52_tailIndex))) (fun (_v54_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_previous)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v54_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v55_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v31_previous)) => (natSelector_successors (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v55_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v36_weight (_v35_induction _v36_weight)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v36_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (natSelector rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous
    _v32_position)) _v36_weight rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v56_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v36_weight (natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position)) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v36_weight
    _v56_endpoint))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector_different
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position)) _v36_weight
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v57_equality :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v31_previous _v32_position)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v31_previous _v32_position) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v58_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v58_endpoint rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v31_previous _v32_position)) _v57_equality)))))) _v36_weight (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    _v36_weight)))))) _v1_bound _v2_selected) _v3_value)

theorem erasure_sum_restore (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v4_index)))) (_v3_weights _v2_selected)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v3_weights)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v6_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v6_index))) _v5_index) ((fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v7_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_index)))) (fun (_v8_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v9_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v9_index)))) (_v3_weights _v2_selected)) _v8_endpoint))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound
    (fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v11_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v11_index))) _v10_index) ((fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v12_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_index)))) (fun (_v13_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v15_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v15_index))) _v14_index) ((fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v16_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_index)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v17_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v17_index)))) (_v3_weights _v2_selected)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v18_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v18_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v19_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v20_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v22_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v22_index))) _v21_index) ((fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v23_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v21_index)))) _v20_endpoint)) (sum_pointwise_add _v1_bound (fun
    (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v24_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v24_index))) (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v25_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v26_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v26_index)))) (_v3_weights _v2_selected)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v28_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v29_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v29_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v30_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v31_index)))) _v28_endpoint))) rfl (_v3_weights
    _v2_selected) (sum_singleton _v1_bound _v2_selected (_v3_weights _v2_selected)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v3_weights) (sum_pointwise_equal _v1_bound (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v33_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v33_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_weights _v33_index))) _v32_index) ((fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v34_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) (_v3_weights _v2_selected)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v32_index))) _v3_weights (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (erasure_pointwise_restore _v1_bound _v2_selected _v3_weights
    _v35_index))))

theorem successor_not_le_self (_v1_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_impossible :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_value)
    _v1_value)) : False :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v4_impossible : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) _v3_length)), False) : Prop)) (fun (_v5_impossible :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_impossible))) (fun (_v6_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_induction : ((∀ (_v7_impossible :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)
    _v6_previous)), False) : Prop)) => (fun (_v9_impossible : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous))) => (_v8_induction
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previous) _v6_previous _v9_impossible))))) _v1_value) _v2_impossible)

theorem tripling_allocation_preserved (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_total :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_current : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound))
    (_v4_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v5_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound))
    (_v6_earlierBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v4_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current))) (_v7_totalEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v5_weights) = _v2_total)) (_v9_supported : ((∀ (_v8_later :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v8_later)) → ((_v5_weights _v8_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) : (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v10_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v10_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v10_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = _v2_total)
    ((∀ (_v11_later : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v3_current) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v11_later)) → (((fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v12_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v12_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v12_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v12_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v11_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) :=
  (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_bound _v5_weights) (fun (_v13_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v14_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v13_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v15_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v15_index)))) (_v5_weights _v3_current)) (fun
    (_v16_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v17_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v17_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v17_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v17_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v16_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v18_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v18_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v19_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v20_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v21_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v21_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v21_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v21_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v20_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v23_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v23_index))) _v22_index) ((fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v24_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_index)))) (fun (_v25_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v26_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v26_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v26_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v26_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v25_endpoint)) (sum_pointwise_equal _v1_bound (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v27_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v27_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v29_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v29_index))) _v28_index) ((fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v30_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v28_index))) (fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v33_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v33_index))) _v32_index) ((fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v34_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v32_index))) _v31_index)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v35_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v36_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v36_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v36_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v36_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v31_index)
    _v35_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v37_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v39_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v39_index))) _v38_index) ((fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v40_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v38_index))) _v31_index) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v42_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v42_index))) _v41_index) ((fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v43_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v41_index))) _v31_index) _v37_endpoint))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v45_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v45_index))) _v44_index) ((fun (_v46_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v46_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v44_index))) _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero ((fun (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v48_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v48_index))) _v47_index) ((fun (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v49_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v47_index))) _v31_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v50_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v50_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v51_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v51_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (sum_pointwise_add _v1_bound (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v52_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v52_index))) (fun (_v53_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v53_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v54_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v54_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v54_index)))) (_v5_weights _v3_current)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v55_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v55_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v56_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v57_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v57_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v57_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v58_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v58_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v59_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v59_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v59_index)))) _v56_endpoint))) rfl (_v5_weights
    _v3_current) (sum_singleton _v1_bound _v4_earlier (_v5_weights _v3_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v5_weights) (erasure_sum_restore _v1_bound _v3_current
    _v5_weights)) _v2_total _v7_totalEquality) (fun (_v60_later : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (fun (_v61_atOrAbove : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v60_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v62_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v63_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v63_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v63_index))) _v60_later) ((fun (_v64_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v64_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v62_endpoint))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v65_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v65_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v65_index))) _v60_later) ((fun (_v66_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v66_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (fun (_v67_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v68_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v68_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v68_index))) _v60_later) ((fun (_v69_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v69_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v67_endpoint (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((fun (_v70_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v70_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (fun (_v71_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v72_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v72_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v72_index))) _v60_later) ((fun (_v73_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v73_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) _v71_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v74_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v74_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v74_index))) _v60_later) (fun (_v75_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v76_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v76_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v76_index))) _v60_later) ((fun (_v77_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v77_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v75_endpoint ((fun (_v78_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v78_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (xmlSumElim% ((fun (_v79_equalCurrent :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current))) => (natSelector_equal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v60_later) _v79_equalCurrent))) ((fun (_v80_notCurrent :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)) → False) : Prop)) => (Or.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.natCompareLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v3_current) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)) (fun (_v81_strict :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v3_current) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v5_weights _v60_later) (fun (_v82_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v83_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v83_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v83_index))) _v60_later) _v82_endpoint))
    (natSelector_different (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v60_later) _v80_notCurrent)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v9_supported _v60_later _v81_strict))) (fun (_v84_backward :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v60_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current))) => (@False.elim (((fun (_v85_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v85_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v85_index))) _v60_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v80_notCurrent
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v60_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current) _v84_backward _v61_atOrAbove)))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v60_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v86_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v86_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later) (fun (_v87_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((fun (_v88_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v88_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v87_endpoint))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v89_equalEarlier :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier))) => (successor_not_le_self
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (fun (_v90_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v4_earlier)) _v90_endpoint)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v4_earlier)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later) _v6_earlierBound _v61_atOrAbove)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) _v89_equalEarlier)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v91_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v91_endpoint))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))

theorem preserveTriplingAllocationData (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_total :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_current : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound))
    (_v4_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v5_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound))
    (_v6_earlierBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v4_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current))) (_v7_totalEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v5_weights) = _v2_total)) (_v9_supported : ((∀ (_v8_later :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v8_later)) → ((_v5_weights _v8_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) : (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v10_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v10_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v10_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = _v2_total)
    ((∀ (_v11_later : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v3_current) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v11_later)) → (((fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v12_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v12_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v12_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v12_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v11_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) :=
  (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_bound _v5_weights) (fun (_v13_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v14_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v13_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v15_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v15_index)))) (_v5_weights _v3_current)) (fun
    (_v16_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v17_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v17_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v17_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v17_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v16_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v18_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v18_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v19_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v20_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v21_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v21_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v21_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v21_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v20_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v23_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v23_index))) _v22_index) ((fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v24_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_index)))) (fun (_v25_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v26_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v26_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v26_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v26_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v25_endpoint)) (sum_pointwise_equal _v1_bound (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v27_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v27_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v29_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v29_index))) _v28_index) ((fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v30_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v28_index))) (fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v33_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v33_index))) _v32_index) ((fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v34_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v32_index))) _v31_index)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v35_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v36_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v36_index)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v36_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v36_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v31_index)
    _v35_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v37_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v39_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v39_index))) _v38_index) ((fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v40_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v38_index))) _v31_index) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v42_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v42_index))) _v41_index) ((fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v43_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v41_index))) _v31_index) _v37_endpoint))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v45_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v45_index))) _v44_index) ((fun (_v46_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v46_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v44_index))) _v31_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero ((fun (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v48_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v48_index))) _v47_index) ((fun (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v49_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v47_index))) _v31_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v50_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v50_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v51_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v51_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (sum_pointwise_add _v1_bound (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v52_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v52_index))) (fun (_v53_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v53_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v54_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v54_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v54_index)))) (_v5_weights _v3_current)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v55_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v55_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v56_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v57_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v57_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v57_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v58_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v58_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v59_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v59_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v59_index)))) _v56_endpoint))) rfl (_v5_weights
    _v3_current) (sum_singleton _v1_bound _v4_earlier (_v5_weights _v3_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v5_weights) (erasure_sum_restore _v1_bound _v3_current
    _v5_weights)) _v2_total _v7_totalEquality) (fun (_v60_later : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (fun (_v61_atOrAbove : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v60_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v62_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v63_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v63_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v63_index))) _v60_later) ((fun (_v64_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v64_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v62_endpoint))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v65_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v65_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v65_index))) _v60_later) ((fun (_v66_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v66_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (fun (_v67_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v68_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v68_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v68_index))) _v60_later) ((fun (_v69_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v69_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v67_endpoint (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((fun (_v70_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v70_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (fun (_v71_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v72_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v72_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v72_index))) _v60_later) ((fun (_v73_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v73_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) _v71_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v74_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v74_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v74_index))) _v60_later) (fun (_v75_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v76_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v76_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v76_index))) _v60_later) ((fun (_v77_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v77_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v75_endpoint ((fun (_v78_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v78_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (xmlSumElim% ((fun (_v79_equalCurrent :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current))) => (natSelector_equal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v60_later) _v79_equalCurrent))) ((fun (_v80_notCurrent :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)) → False) : Prop)) => (Or.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.natCompareLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v3_current) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)) (fun (_v81_strict :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v3_current) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v5_weights _v60_later) (fun (_v82_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v83_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v83_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v83_index))) _v60_later) _v82_endpoint))
    (natSelector_different (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v60_later) _v80_notCurrent)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v9_supported _v60_later _v81_strict))) (fun (_v84_backward :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v60_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current))) => (@False.elim (((fun (_v85_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v85_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v5_weights _v85_index))) _v60_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v80_notCurrent
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v60_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current) _v84_backward _v61_atOrAbove)))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v60_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v86_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v86_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later) (fun (_v87_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((fun (_v88_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v88_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v60_later)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v87_endpoint))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (_v5_weights _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v89_equalEarlier :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier))) => (successor_not_le_self
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (fun (_v90_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v4_earlier)) _v90_endpoint)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v4_earlier)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later) _v6_earlierBound _v61_atOrAbove)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier) _v89_equalEarlier)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v91_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v91_endpoint))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic

end
