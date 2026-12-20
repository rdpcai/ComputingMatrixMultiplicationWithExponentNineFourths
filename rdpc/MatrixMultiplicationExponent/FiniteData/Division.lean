import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.FiniteData.Division

theorem addRight_cancel (_v1_a : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_b :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_c : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_equality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v3_c) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b
    _v3_c))) : (_v1_a = _v2_b) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v5_index) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_b _v5_index)) → (_v1_a = _v2_b)) : Prop)) (fun (_v6_zeroEquality : (_v1_a = _v2_b)) => _v6_zeroEquality) (fun
    (_v7_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_induction :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v7_previous) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_b _v7_previous)) → (_v1_a = _v2_b)) : Prop)) => (fun (_v9_successorEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previous))
    = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previous)))) => (_v8_induction (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_b
    _v7_previous) _v9_successorEquality))))) _v3_c) _v4_equality)

def advanceDivision (_v1_p : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_q :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_r : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_c :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PSigma (fun (_v5_quotient :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_remainder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) :=
  (show (PSigma (fun (_v7_quotient : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v8_remainder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) from (match _v4_c
    with
| (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_q) (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_p))
| (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_remaining) => (PSigma.mk _v2_q (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_r) _v9_remaining))))

def divideWithRemainder (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_denominatorPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PSigma (fun (_v3_quotient :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v4_remainder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (PSigma (fun (_v6_quotient : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v7_remainder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))) (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v2_denominatorPredecessor)) (fun (_v8_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_induction :
    (PSigma (fun (_v9_quotient : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_remainder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))) => (advanceDivision
    _v2_denominatorPredecessor (PSigma.fst _v11_induction) (PSigma.fst (PSigma.snd _v11_induction)) (PSigma.snd (PSigma.snd
    _v11_induction))))) _v1_n)

theorem advanceDivision_invariants (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_p :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_q : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_r :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_c : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_value :
    (_v1_n = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_q
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) _v4_r))) (_v7_balance :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_r _v5_c) = _v2_p)) : (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_n) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (advanceDivision _v2_p _v3_q _v4_r _v5_c))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) (PSigma.fst (PSigma.snd (advanceDivision _v2_p _v3_q _v4_r
    _v5_c))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (advanceDivision _v2_p _v3_q _v4_r
    _v5_c))) (PSigma.snd (PSigma.snd (advanceDivision _v2_p _v3_q _v4_r _v5_c)))) = _v2_p)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_r _v8_index) = _v2_p) → (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_n) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (advanceDivision _v2_p _v3_q _v4_r _v8_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) (PSigma.fst (PSigma.snd (advanceDivision _v2_p _v3_q _v4_r
    _v8_index))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (advanceDivision _v2_p _v3_q _v4_r
    _v8_index))) (PSigma.snd (PSigma.snd (advanceDivision _v2_p _v3_q _v4_r _v8_index)))) = _v2_p))) : Prop)) (fun (_v9_at_zero :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_r rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = _v2_p)) =>
    (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_q (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) (fun (_v10_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_n) _v10_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_r (fun (_v11_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_n)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_q
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_endpoint)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_n (fun (_v12_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_n) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_q
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) _v4_r) _v6_value) _v2_p _v9_at_zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_q)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_q)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) (fun (_v13_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_q)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_q (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul _v3_q
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)))) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    _v2_p))) (fun (_v14_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_induction :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_r _v14_previous) = _v2_p) → (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_n) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (advanceDivision _v2_p _v3_q _v4_r _v14_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) (PSigma.fst (PSigma.snd (advanceDivision _v2_p _v3_q _v4_r
    _v14_previous))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (advanceDivision _v2_p _v3_q
    _v4_r _v14_previous))) (PSigma.snd (PSigma.snd (advanceDivision _v2_p _v3_q _v4_r _v14_previous)))) = _v2_p))) : Prop)) =>
    (fun (_v16_at_succ : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_r
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previous)) = _v2_p)) => (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_n (fun (_v17_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_n) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_q
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_p)) _v4_r) _v6_value) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_r
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previous)) (fun (_v18_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_r) _v14_previous)
    _v18_endpoint)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v4_r _v14_previous) _v2_p _v16_at_succ))))) _v5_c)
    _v7_balance)

theorem divideWithRemainder_invariants (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_denominatorPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (And (_v1_n = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (divideWithRemainder _v1_n _v2_denominatorPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_denominatorPredecessor)) (PSigma.fst (PSigma.snd
    (divideWithRemainder _v1_n _v2_denominatorPredecessor))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (divideWithRemainder _v1_n _v2_denominatorPredecessor))) (PSigma.snd (PSigma.snd (divideWithRemainder _v1_n
    _v2_denominatorPredecessor)))) = _v2_denominatorPredecessor)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (And (_v3_index = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (divideWithRemainder _v3_index _v2_denominatorPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_denominatorPredecessor)) (PSigma.fst (PSigma.snd (divideWithRemainder _v3_index _v2_denominatorPredecessor)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (divideWithRemainder _v3_index
    _v2_denominatorPredecessor))) (PSigma.snd (PSigma.snd (divideWithRemainder _v3_index _v2_denominatorPredecessor)))) =
    _v2_denominatorPredecessor))) (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_denominatorPredecessor)) (fun (_v4_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_denominatorPredecessor)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_denominatorPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v2_denominatorPredecessor)) (fun (_v5_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v6_induction : (And (_v5_previous =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (divideWithRemainder _v5_previous _v2_denominatorPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_denominatorPredecessor)) (PSigma.fst (PSigma.snd (divideWithRemainder _v5_previous _v2_denominatorPredecessor)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (divideWithRemainder _v5_previous
    _v2_denominatorPredecessor))) (PSigma.snd (PSigma.snd (divideWithRemainder _v5_previous _v2_denominatorPredecessor)))) =
    _v2_denominatorPredecessor))) => (advanceDivision_invariants _v5_previous _v2_denominatorPredecessor (PSigma.fst
    (divideWithRemainder _v5_previous _v2_denominatorPredecessor)) (PSigma.fst (PSigma.snd (divideWithRemainder _v5_previous
    _v2_denominatorPredecessor))) (PSigma.snd (PSigma.snd (divideWithRemainder _v5_previous _v2_denominatorPredecessor)))
    (And.left _v6_induction) (And.right _v6_induction)))) _v1_n)

theorem divideWithRemainder_countdown (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_denominatorPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (divideWithRemainder _v1_n _v2_denominatorPredecessor))) (PSigma.snd (PSigma.snd (divideWithRemainder _v1_n
    _v2_denominatorPredecessor)))) = _v2_denominatorPredecessor) :=
  (And.right (divideWithRemainder_invariants _v1_n _v2_denominatorPredecessor))

theorem divideWithRemainder_value (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_denominatorPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (_v1_n = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (divideWithRemainder _v1_n _v2_denominatorPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_denominatorPredecessor)) (PSigma.fst (PSigma.snd
    (divideWithRemainder _v1_n _v2_denominatorPredecessor))))) :=
  (And.left (divideWithRemainder_invariants _v1_n _v2_denominatorPredecessor))

theorem leftBoundBySum (_v1_a : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_b :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_a _v2_b)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_index (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_index
    _v2_b))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_b)) (fun (_v4_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v5_induction : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous _v2_b))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous _v2_b)) (fun (_v6_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previous) _v6_endpoint))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v4_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_previous _v2_b) _v5_induction) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previous) _v2_b) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previous) _v2_b) (fun (_v7_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previous)
    _v2_b))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_previous _v2_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v4_previous _v2_b))))) _v1_a)

theorem successor_notBelow (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_evidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_n) _v1_n)) :
    False :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_index)
    _v3_index) → False) : Prop)) (fun (_v4_badAtZero : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_badAtZero)))
    (fun (_v5_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v6_induction :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)
    _v5_previous) → False) : Prop)) => (fun (_v7_badAtSuccessor : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous))) => (_v6_induction
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previous) _v5_previous _v7_badAtSuccessor))))) _v1_n) _v2_evidence)

end rdpc.MatrixMultiplicationExponent.FiniteData.Division

end
