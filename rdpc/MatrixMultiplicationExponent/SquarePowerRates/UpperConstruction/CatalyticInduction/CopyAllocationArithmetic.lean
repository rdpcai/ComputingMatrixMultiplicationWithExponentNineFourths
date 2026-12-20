import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.FiniteData.Division
import rdpc.MatrixMultiplicationExponent.IncidenceActions
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CopyAllocationArithmetic

def chooseNat (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_yes : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_no :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (xmlSumElim% ((fun (_v5_equal : (_v1_left = _v2_right)) => _v3_yes)) ((fun (_v6_unequal : (((_v1_left = _v2_right) → False) :
    Prop)) => _v4_no)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_left _v2_right)))

theorem chooseNatEqual (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_yes : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_no :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_evidence : (_v1_left = _v2_right)) : ((chooseNat _v1_left _v2_right
    _v3_yes _v4_no) = _v3_yes) :=
  (xmlSumRec% ((fun (_v8_decision : (rdpc.MatrixMultiplicationExponent.FiniteData.EqualityDecision
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_left _v2_right)) => ((xmlSumElim% ((fun (_v9_equal : (_v1_left =
    _v2_right)) => _v3_yes)) ((fun (_v10_unequal : (((_v1_left = _v2_right) → False) : Prop)) => _v4_no)) (_v8_decision)) =
    _v3_yes))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_left _v2_right)) ((fun (_v6_equal :
    (_v1_left = _v2_right)) => rfl)) ((fun (_v7_unequal : (((_v1_left = _v2_right) → False) : Prop)) => (@False.elim (_v4_no =
    _v3_yes) (_v7_unequal _v5_evidence)))))

theorem chooseNatUnequal (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_yes : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_no :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_evidence : (((_v1_left = _v2_right) → False) : Prop)) : ((chooseNat
    _v1_left _v2_right _v3_yes _v4_no) = _v4_no) :=
  (xmlSumRec% ((fun (_v8_decision : (rdpc.MatrixMultiplicationExponent.FiniteData.EqualityDecision
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_left _v2_right)) => ((xmlSumElim% ((fun (_v9_equal : (_v1_left =
    _v2_right)) => _v3_yes)) ((fun (_v10_unequal : (((_v1_left = _v2_right) → False) : Prop)) => _v4_no)) (_v8_decision)) =
    _v4_no))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_left _v2_right)) ((fun (_v6_equal : (_v1_left
    = _v2_right)) => (@False.elim (_v3_yes = _v4_no) (_v5_evidence _v6_equal)))) ((fun (_v7_unequal : (((_v1_left = _v2_right) →
    False) : Prop)) => rfl)))

def eraseMass (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound) :=
  (fun (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (chooseNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_values _v4_index)))

def pointMass (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_amount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound) :=
  (fun (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (chooseNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position) _v3_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))

theorem restorePointMass (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v4_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass
    _v1_bound _v2_position _v3_values) _v4_index) ((pointMass _v1_bound _v2_position (_v3_values _v2_position)) _v4_index)) =
    (_v3_values _v4_index)) :=
  (xmlSumElim% ((fun (_v5_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_values _v2_position) (fun (_v6_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v3_values) _v4_index) ((pointMass
    _v1_bound _v2_position (_v3_values _v2_position)) _v4_index)) _v6_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_values _v2_position)) (fun (_v7_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v3_values) _v4_index) ((pointMass
    _v1_bound _v2_position (_v3_values _v2_position)) _v4_index)) _v7_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((pointMass _v1_bound _v2_position (_v3_values _v2_position))
    _v4_index)) (fun (_v8_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound
    _v2_position _v3_values) _v4_index) ((pointMass _v1_bound _v2_position (_v3_values _v2_position)) _v4_index))
    _v8_substituted)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((eraseMass _v1_bound _v2_position _v3_values)
    _v4_index) (fun (_v9_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound
    _v2_position _v3_values) _v4_index) ((pointMass _v1_bound _v2_position (_v3_values _v2_position)) _v4_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_substituted ((pointMass _v1_bound _v2_position (_v3_values
    _v2_position)) _v4_index)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (chooseNatEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_values _v4_index) _v5_equal))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_values
    _v2_position)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((pointMass _v1_bound _v2_position (_v3_values
    _v2_position)) _v4_index) (fun (_v10_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((pointMass _v1_bound _v2_position (_v3_values _v2_position))
    _v4_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v10_substituted))) rfl (_v3_values _v2_position) (chooseNatEqual (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v4_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position) (_v3_values _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_equal))) (_v3_values _v2_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (_v3_values _v2_position))) (_v3_values _v4_index) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_values _v4_index) (fun (_v11_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_substituted
    (_v3_values _v4_index))) rfl (_v3_values _v2_position) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)
    _v4_index (fun (_v12_substituted : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_values _v4_index) (_v3_values _v12_substituted))) rfl _v2_position
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_bound _v4_index _v2_position _v5_equal)))))) ((fun
    (_v13_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)) → False) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_values _v4_index)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v14_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v3_values) _v4_index) ((pointMass
    _v1_bound _v2_position (_v3_values _v2_position)) _v4_index)) _v14_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_values _v4_index)
    ((pointMass _v1_bound _v2_position (_v3_values _v2_position)) _v4_index)) (fun (_v15_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v3_values) _v4_index) ((pointMass
    _v1_bound _v2_position (_v3_values _v2_position)) _v4_index)) _v15_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((eraseMass _v1_bound _v2_position _v3_values) _v4_index) (fun
    (_v16_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v3_values) _v4_index) ((pointMass
    _v1_bound _v2_position (_v3_values _v2_position)) _v4_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v16_substituted ((pointMass _v1_bound _v2_position (_v3_values _v2_position)) _v4_index)))) rfl (_v3_values _v4_index)
    (chooseNatUnequal (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v3_values _v4_index) _v13_unequal))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_values _v4_index)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((pointMass
    _v1_bound _v2_position (_v3_values _v2_position)) _v4_index) (fun (_v17_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_values _v4_index) ((pointMass _v1_bound _v2_position (_v3_values
    _v2_position)) _v4_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_values _v4_index) _v17_substituted))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (chooseNatUnequal (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v4_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position) (_v3_values _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_unequal))) (_v3_values _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (_v3_values _v4_index)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v4_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position))))

theorem sumSparse (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v5_support
    : ((∀ (_v4_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)),
    ((((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)) → False) : Prop) → ((_v3_values _v4_other) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v3_values) = (_v3_values _v2_position)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v6_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_bound)) => ((∀ (_v8_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_bound)), ((((∀
    (_v9_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_bound)),
    ((((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v6_bound _v9_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v6_bound _v7_position)) → False) : Prop) → ((_v8_values _v9_other) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_bound _v8_values) = (_v8_values _v7_position))) : Prop)) : Prop))
    (fun (_v10_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_bound))) => (fun (_v13_support : ((∀ (_v12_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_bound))),
    ((((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_bound)
    _v12_other) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_bound))) → False) : Prop) → ((_v11_values _v12_other)
    = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_bound)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (fun (_v14_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_bound) _v11_values) _v14_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v10_bound (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) => (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_bound _v15_index))))) (fun (_v16_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_bound)
    _v11_values) _v16_substituted)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v10_bound _v11_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v11_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v10_bound)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_bound (fun
    (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) => (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_bound _v17_index)))) (fun (_v18_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v11_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v10_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_bound (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) => (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_bound _v19_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v11_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v10_bound)) _v18_substituted))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_bound) (fun (_v20_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_bound (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) => (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_bound _v21_index)))) _v20_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_bound (fun
    (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v23_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_bound (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) => (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_bound _v24_index)))) _v23_substituted))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.sumNatCongr _v10_bound (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) => (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_bound _v25_index))) (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) => (_v13_support
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_bound _v27_index) (fun (_v28_impossible :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_bound _v27_index)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_bound)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v10_bound _v27_index) _v28_impossible))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_bound)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.sumNatConstant _v10_bound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul _v10_bound)))) (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (_v11_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_bound))))))) (fun (_v29_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v30_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v29_bound)) => (fun (_v33_induction : ((∀ (_v31_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v29_bound)), ((((∀ (_v32_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)), ((((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_bound _v32_other) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_bound _v30_previous)) → False) : Prop) →
    ((_v31_values _v32_other) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v29_bound _v31_values) = (_v31_values _v30_previous))) : Prop)) :
    Prop)) => (fun (_v34_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_bound))) => (fun
    (_v36_support : ((∀ (_v35_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_bound))),
    ((((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_bound)
    _v35_other) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v29_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v30_previous))) → False) : Prop) →
    ((_v34_values _v35_other) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v29_bound (fun
    (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v37_index)))) (fun (_v38_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_bound)
    _v34_values) _v38_substituted)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v29_bound (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v39_index))))) (fun (_v40_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_bound)
    _v34_values) _v40_substituted)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v29_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v29_bound (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v41_index))))) (fun (_v42_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_bound)
    _v34_values) _v42_substituted)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v29_bound _v34_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v29_bound (fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v43_index))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v29_bound)) (fun (_v44_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v29_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v29_bound (fun (_v45_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v45_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v44_substituted (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v29_bound (fun (_v46_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v46_index))))))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v36_support (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v29_bound) (fun (_v47_impossible : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v29_bound)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v29_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v30_previous)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_bound _v30_previous) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v48_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v48_substituted
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_bound _v30_previous)) _v47_impossible))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v29_bound (fun (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v49_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v29_bound (fun
    (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v50_index)))))) (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v30_previous)) (_v33_induction (fun (_v51_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v51_index))) (fun (_v52_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_bound)) => (fun (_v53_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_bound _v52_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_bound _v30_previous)) → False) : Prop)) => (_v36_support
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v52_other) (fun (_v54_impossible :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v52_other)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v29_bound _v30_previous)))) => (_v53_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_injective (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_bound _v52_other) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_bound _v30_previous)
    _v54_impossible))))))))))))) _v1_bound _v2_position) _v3_values _v5_support)

theorem sumPointMass (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_amount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (pointMass _v1_bound _v2_position _v3_amount)) = _v3_amount)
    :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((pointMass _v1_bound _v2_position _v3_amount) _v2_position) (fun
    (_v4_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (pointMass _v1_bound _v2_position _v3_amount))
    _v4_substituted)) (sumSparse _v1_bound _v2_position (pointMass _v1_bound _v2_position _v3_amount) (fun (_v5_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (fun (_v6_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)) → False) : Prop)) => (chooseNatUnequal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_other)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position) _v3_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_different)))) _v3_amount (chooseNatEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position) _v3_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rfl))

theorem sumEraseMass (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass
    _v1_bound _v2_position _v3_values)) (_v3_values _v2_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_bound _v3_values)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v3_values) _v4_index) ((pointMass
    _v1_bound _v2_position (_v3_values _v2_position)) _v4_index)))) (fun (_v5_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass
    _v1_bound _v2_position _v3_values)) (_v3_values _v2_position)) _v5_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass _v1_bound _v2_position _v3_values))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (pointMass _v1_bound _v2_position (_v3_values _v2_position))))
    (fun (_v6_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass _v1_bound _v2_position _v3_values)) (_v3_values
    _v2_position)) _v6_substituted)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_values _v2_position) (fun
    (_v7_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass
    _v1_bound _v2_position _v3_values)) (_v3_values _v2_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass _v1_bound _v2_position _v3_values))
    _v7_substituted))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (pointMass _v1_bound _v2_position
    (_v3_values _v2_position))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (pointMass _v1_bound _v2_position (_v3_values _v2_position)))
    (fun (_v8_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_substituted (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_bound (pointMass _v1_bound _v2_position (_v3_values _v2_position))))) rfl (_v3_values _v2_position) (sumPointMass
    _v1_bound _v2_position (_v3_values _v2_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v3_values) _v9_index) ((pointMass
    _v1_bound _v2_position (_v3_values _v2_position)) _v9_index)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass
    _v1_bound _v2_position _v3_values) _v10_index) ((pointMass _v1_bound _v2_position (_v3_values _v2_position)) _v10_index))))
    (fun (_v11_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_substituted (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_bound (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v3_values) _v12_index) ((pointMass
    _v1_bound _v2_position (_v3_values _v2_position)) _v12_index)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass _v1_bound _v2_position _v3_values))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (pointMass _v1_bound _v2_position (_v3_values _v2_position))))
    (rdpc.MatrixMultiplicationExponent.IncidenceActions.fiberSum_add _v1_bound (eraseMass _v1_bound _v2_position _v3_values)
    (pointMass _v1_bound _v2_position (_v3_values _v2_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound
    _v3_values) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.sumNatCongr _v1_bound (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass
    _v1_bound _v2_position _v3_values) _v13_index) ((pointMass _v1_bound _v2_position (_v3_values _v2_position)) _v13_index)))
    _v3_values (fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (restorePointMass _v1_bound
    _v2_position _v3_values _v14_index))))

theorem chooseNatSame (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((chooseNat
    _v1_left _v2_right _v3_value _v3_value) = _v3_value) :=
  (xmlSumRec% ((fun (_v6_decision : (rdpc.MatrixMultiplicationExponent.FiniteData.EqualityDecision
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_left _v2_right)) => ((xmlSumElim% ((fun (_v7_equal : (_v1_left =
    _v2_right)) => _v3_value)) ((fun (_v8_unequal : (((_v1_left = _v2_right) → False) : Prop)) => _v3_value)) (_v6_decision)) =
    _v3_value))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v1_left _v2_right)) ((fun (_v4_equal :
    (_v1_left = _v2_right)) => rfl)) ((fun (_v5_unequal : (((_v1_left = _v2_right) → False) : Prop)) => rfl)))

theorem moveMassSupport (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_donor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v1_bound)) (_v6_support : ((∀ (_v5_later : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v2_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_later)) → ((_v4_values _v5_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) (_v7_donorEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v3_donor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position))) : ((∀ (_v8_later :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v8_later)) → (((fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass
    _v1_bound _v2_position _v4_values) _v9_index) ((pointMass _v1_bound _v3_donor (_v4_values _v2_position)) _v9_index)))
    _v8_later) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop) :=
  (fun (_v10_later : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (fun (_v11_bound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v2_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_later))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v12_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v4_values) _v10_later) ((pointMass
    _v1_bound _v3_donor (_v4_values _v2_position)) _v10_later)) _v12_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((pointMass _v1_bound _v3_donor (_v4_values _v2_position)) _v10_later))
    (fun (_v13_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound
    _v2_position _v4_values) _v10_later) ((pointMass _v1_bound _v3_donor (_v4_values _v2_position)) _v10_later))
    _v13_substituted)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((eraseMass _v1_bound _v2_position _v4_values)
    _v10_later) (fun (_v14_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound
    _v2_position _v4_values) _v10_later) ((pointMass _v1_bound _v3_donor (_v4_values _v2_position)) _v10_later))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v14_substituted ((pointMass _v1_bound _v3_donor (_v4_values _v2_position))
    _v10_later)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (Or.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.natCompareLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v2_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_later)) (fun (_v15_strictlyLater :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v2_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_later))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (chooseNat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v10_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v16_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    ((eraseMass _v1_bound _v2_position _v4_values) _v10_later) _v16_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v4_values _v10_later) (fun (_v17_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (chooseNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_values _v10_later)) (chooseNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v17_substituted))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_support _v10_later _v15_strictlyLater))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (chooseNatSame (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v10_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v18_reverseBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v10_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position))) => (chooseNatEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_values _v10_later)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v10_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position) _v18_reverseBound _v11_bound)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((pointMass
    _v1_bound _v3_donor (_v4_values _v2_position)) _v10_later) (fun (_v19_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((pointMass _v1_bound
    _v3_donor (_v4_values _v2_position)) _v10_later)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v19_substituted))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (chooseNatUnequal (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v10_later) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_donor) (_v4_values _v2_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v20_impossible :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_later) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_donor))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.successor_notBelow
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_donor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_donor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_donor) _v7_donorEarlier (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_later)
    (fun (_v21_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v2_position) _v21_substituted)) _v11_bound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_donor)
    _v20_impossible))))))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))

theorem sumMoveMass (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_donor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v1_bound)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun (_v5_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass
    _v1_bound _v2_position _v4_values) _v5_index) ((pointMass _v1_bound _v3_donor (_v4_values _v2_position)) _v5_index)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v4_values)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass _v1_bound _v2_position _v4_values)) (_v4_values
    _v2_position)) (fun (_v6_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v4_values) _v7_index) ((pointMass
    _v1_bound _v3_donor (_v4_values _v2_position)) _v7_index)))) _v6_substituted)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass _v1_bound _v2_position _v4_values))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (pointMass _v1_bound _v3_donor (_v4_values _v2_position))))
    (fun (_v8_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((eraseMass _v1_bound _v2_position _v4_values) _v9_index) ((pointMass
    _v1_bound _v3_donor (_v4_values _v2_position)) _v9_index)))) _v8_substituted))
    (rdpc.MatrixMultiplicationExponent.IncidenceActions.fiberSum_add _v1_bound (eraseMass _v1_bound _v2_position _v4_values)
    (pointMass _v1_bound _v3_donor (_v4_values _v2_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass _v1_bound _v2_position _v4_values)) (_v4_values
    _v2_position)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (pointMass _v1_bound _v3_donor (_v4_values _v2_position))) (fun
    (_v10_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass
    _v1_bound _v2_position _v4_values)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (pointMass _v1_bound
    _v3_donor (_v4_values _v2_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (eraseMass _v1_bound _v2_position _v4_values))
    _v10_substituted))) rfl (_v4_values _v2_position) (sumPointMass _v1_bound _v3_donor (_v4_values _v2_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v4_values) (sumEraseMass _v1_bound _v2_position _v4_values))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CopyAllocationArithmetic

end
