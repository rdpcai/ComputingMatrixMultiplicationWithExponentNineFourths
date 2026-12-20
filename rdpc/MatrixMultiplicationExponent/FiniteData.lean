import rdpc.Support

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

local macro_rules
  | `(inductive $typeName:ident : Type where
      | $zeroName:ident : ($zeroType:ident)
      | $succName:ident ($_previousName:ident : ($previousType:ident)) : ($succType:ident)) =>
    if typeName.getId == `Nat && zeroName.getId == `zero && succName.getId == `succ &&
       zeroType.getId == typeName.getId && previousType.getId == typeName.getId &&
       succType.getId == typeName.getId then
      let zero := Lean.mkIdentFrom zeroName (typeName.getId ++ zeroName.getId)
      let succ := Lean.mkIdentFrom succName (typeName.getId ++ succName.getId)
      let recursor := Lean.mkIdentFrom typeName (typeName.getId ++ `rec)
      `(abbrev $typeName := _root_.Nat
        @[match_pattern] abbrev $zero : $typeName := _root_.Nat.zero
        @[match_pattern] abbrev $succ : $typeName → $typeName := _root_.Nat.succ
        abbrev $recursor := @_root_.Nat.rec)
    else Lean.Macro.throwUnsupported

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.FiniteData

inductive Nat  : Type where
  | zero : (Nat)
  | succ (_v1_previous : (Nat)) : (Nat)

def dttRec_Nat := @_root_.Nat.rec

inductive NatLE  : (_v1_left : Nat) → (_v2_right : Nat) → Prop where
  | zeroLE : (_v3_bound : Nat) → ((NatLE) Nat.zero _v3_bound)
  | succLE : (_v4_left : Nat) → (_v5_right : Nat) → (_v6_previous : ((NatLE) _v4_left _v5_right)) → ((NatLE) (Nat.succ _v4_left) (Nat.succ _v5_right))

def add (_v1_left : Nat) (_v2_right : Nat) : Nat :=
  (@dttRec_Nat (fun (_v3_value : Nat) => Nat) _v1_left (fun (_v4_previous : Nat) => (fun (_v5_induction : Nat) => (Nat.succ _v5_induction))) _v2_right)

def mul (_v1_left : Nat) (_v2_right : Nat) : Nat :=
  (@dttRec_Nat (fun (_v3_value : Nat) => Nat) Nat.zero (fun (_v4_previous : Nat) => (fun (_v5_induction : Nat) => (add _v5_induction _v1_left))) _v2_right)

def pow (_v1_left : Nat) (_v2_right : Nat) : Nat :=
  (@dttRec_Nat (fun (_v3_value : Nat) => Nat) (Nat.succ Nat.zero) (fun (_v4_previous : Nat) => (fun (_v5_induction : Nat) => (mul _v5_induction _v1_left))) _v2_right)

inductive Fin  : (_v1_bound : Nat) → Type where
  | fzero : (_v2_bound : Nat) → ((Fin) (Nat.succ _v2_bound))
  | fsucc : (_v3_bound : Nat) → (_v4_previous : ((Fin) _v3_bound)) → ((Fin) (Nat.succ _v3_bound))

-- The compiler needs a structural implementation for the indexed recursor.
universe finiteResult
public def runFinRec {motive : (n : Nat) → Fin n → Sort finiteResult}
    (zero : (n : Nat) → motive (n+1) (.fzero n))
    (succ : (n : Nat) → (i : Fin n) → motive n i → motive (n+1) (.fsucc n i)) :
    {n : Nat} → (i : Fin n) → motive n i
  | _, .fzero n => zero n
  | _, .fsucc n i => succ n i (runFinRec zero succ i)

@[csimp] public theorem compileFinRec : @Fin.rec = @runFinRec := by
  funext motive zero succ n i
  induction i with
  | fzero n => rfl
  | fsucc n i ih => exact congrArg (succ n i) ih

abbrev Array (_v1_A : Type) (_v2_length : Nat) : Type _ :=
  (∀ (_v3_index : (Fin _v2_length)), _v1_A)

abbrev Equiv (_v1_A : Type) (_v2_B : Type) : Type _ :=
  (PSigma (fun (_v4_forward : (∀ (_v3_argument : _v1_A), _v2_B)) => (PSigma (fun (_v6_backward : (∀ (_v5_argument : _v2_B),
    _v1_A)) => (And ((∀ (_v7_value : _v1_A), ((_v6_backward (_v4_forward _v7_value)) = _v7_value)) : Prop) ((∀ (_v8_value :
    _v2_B), ((_v4_forward (_v6_backward _v8_value)) = _v8_value)) : Prop))))))

def equivCompose (_v1_A : Type) (_v2_B : Type) (_v3_C : Type) (_v4_first : (Equiv _v1_A _v2_B)) (_v5_second : (Equiv _v2_B _v3_C)) : (Equiv _v1_A _v3_C) :=
  (PSigma.mk (fun (_v6_value : _v1_A) => ((PSigma.fst _v5_second) ((PSigma.fst _v4_first) _v6_value))) (PSigma.mk (fun (_v7_value
    : _v3_C) => ((PSigma.fst (PSigma.snd _v4_first)) ((PSigma.fst (PSigma.snd _v5_second)) _v7_value))) (And.intro (fun (_v8_value
    : _v1_A) => (@Eq.ndrec _v1_A ((PSigma.fst (PSigma.snd _v4_first)) ((PSigma.fst _v4_first) _v8_value)) (fun (_v9_replacement :
    _v1_A) => (@Eq _v1_A ((PSigma.fst (PSigma.snd _v4_first)) ((PSigma.fst (PSigma.snd _v5_second)) ((PSigma.fst _v5_second)
    ((PSigma.fst _v4_first) _v8_value)))) _v9_replacement)) (@Eq.ndrec _v2_B ((PSigma.fst (PSigma.snd _v5_second)) ((PSigma.fst
    _v5_second) ((PSigma.fst _v4_first) _v8_value))) (fun (_v10_replacement : _v2_B) => (@Eq _v1_A ((PSigma.fst (PSigma.snd
    _v4_first)) ((PSigma.fst (PSigma.snd _v5_second)) ((PSigma.fst _v5_second) ((PSigma.fst _v4_first) _v8_value)))) ((PSigma.fst
    (PSigma.snd _v4_first)) _v10_replacement))) rfl ((PSigma.fst _v4_first) _v8_value) ((And.left (PSigma.snd (PSigma.snd
    _v5_second))) ((PSigma.fst _v4_first) _v8_value))) _v8_value ((And.left (PSigma.snd (PSigma.snd _v4_first))) _v8_value))) (fun
    (_v11_value : _v3_C) => (@Eq.ndrec _v3_C ((PSigma.fst _v5_second) ((PSigma.fst (PSigma.snd _v5_second)) _v11_value)) (fun
    (_v12_replacement : _v3_C) => (@Eq _v3_C ((PSigma.fst _v5_second) ((PSigma.fst _v4_first) ((PSigma.fst (PSigma.snd _v4_first))
    ((PSigma.fst (PSigma.snd _v5_second)) _v11_value)))) _v12_replacement)) (@Eq.ndrec _v2_B ((PSigma.fst _v4_first) ((PSigma.fst
    (PSigma.snd _v4_first)) ((PSigma.fst (PSigma.snd _v5_second)) _v11_value))) (fun (_v13_replacement : _v2_B) => (@Eq _v3_C
    ((PSigma.fst _v5_second) ((PSigma.fst _v4_first) ((PSigma.fst (PSigma.snd _v4_first)) ((PSigma.fst (PSigma.snd _v5_second))
    _v11_value)))) ((PSigma.fst _v5_second) _v13_replacement))) rfl ((PSigma.fst (PSigma.snd _v5_second)) _v11_value) ((And.right
    (PSigma.snd (PSigma.snd _v4_first))) ((PSigma.fst (PSigma.snd _v5_second)) _v11_value))) _v11_value ((And.right (PSigma.snd
    (PSigma.snd _v5_second))) _v11_value))))))

def equivIdentity (_v1_A : Type) (_v2_unit : Unit) : (Equiv _v1_A _v1_A) :=
  (PSigma.mk (fun (_v3_value : _v1_A) => _v3_value) (PSigma.mk (fun (_v4_value : _v1_A) => _v4_value) (And.intro (fun (_v5_value : _v1_A) => rfl) (fun (_v6_value : _v1_A) => rfl))))

def equivSum (_v1_A : Type) (_v2_B : Type) (_v3_C : Type) (_v4_D : Type) (_v5_left : (Equiv _v1_A _v3_C)) (_v6_right : (Equiv
    _v2_B _v4_D)) : (Equiv (xmlCoproduct% (_v1_A) (_v2_B)) (xmlCoproduct% (_v3_C) (_v4_D))) :=
  (PSigma.mk (fun (_v7_value : (xmlCoproduct% (_v1_A) (_v2_B))) => (xmlSumElim% ((fun (_v8_leftValue : _v1_A) => (xmlSumInl%
    (_v3_C) (_v4_D) (((PSigma.fst _v5_left) _v8_leftValue))))) ((fun (_v9_rightValue : _v2_B) => (xmlSumInr% (_v3_C) (_v4_D)
    (((PSigma.fst _v6_right) _v9_rightValue))))) (_v7_value))) (PSigma.mk (fun (_v10_value : (xmlCoproduct% (_v3_C) (_v4_D))) =>
    (xmlSumElim% ((fun (_v11_leftValue : _v3_C) => (xmlSumInl% (_v1_A) (_v2_B) (((PSigma.fst (PSigma.snd _v5_left))
    _v11_leftValue))))) ((fun (_v12_rightValue : _v4_D) => (xmlSumInr% (_v1_A) (_v2_B) (((PSigma.fst (PSigma.snd _v6_right))
    _v12_rightValue))))) (_v10_value))) (And.intro (fun (_v13_value : (xmlCoproduct% (_v1_A) (_v2_B))) => (xmlSumRec% ((fun
    (_v18_choice : (xmlCoproduct% (_v1_A) (_v2_B))) => ((xmlSumElim% ((fun (_v19_leftValue : _v3_C) => (xmlSumInl% (_v1_A) (_v2_B)
    (((PSigma.fst (PSigma.snd _v5_left)) _v19_leftValue))))) ((fun (_v20_rightValue : _v4_D) => (xmlSumInr% (_v1_A) (_v2_B)
    (((PSigma.fst (PSigma.snd _v6_right)) _v20_rightValue))))) ((xmlSumElim% ((fun (_v21_leftValue : _v1_A) => (xmlSumInl% (_v3_C)
    (_v4_D) (((PSigma.fst _v5_left) _v21_leftValue))))) ((fun (_v22_rightValue : _v2_B) => (xmlSumInr% (_v3_C) (_v4_D)
    (((PSigma.fst _v6_right) _v22_rightValue))))) (_v18_choice)))) = _v18_choice))) (_v13_value) ((fun (_v14_leftValue : _v1_A) =>
    (@Eq.ndrec _v1_A ((PSigma.fst (PSigma.snd _v5_left)) ((PSigma.fst _v5_left) _v14_leftValue)) (fun (_v15_replacement : _v1_A)
    => ((xmlSumInl% (_v1_A) (_v2_B) (((PSigma.fst (PSigma.snd _v5_left)) ((PSigma.fst _v5_left) _v14_leftValue)))) = (xmlSumInl%
    (_v1_A) (_v2_B) (_v15_replacement)))) rfl _v14_leftValue ((And.left (PSigma.snd (PSigma.snd _v5_left))) _v14_leftValue))))
    ((fun (_v16_rightValue : _v2_B) => (@Eq.ndrec _v2_B ((PSigma.fst (PSigma.snd _v6_right)) ((PSigma.fst _v6_right)
    _v16_rightValue)) (fun (_v17_replacement : _v2_B) => ((xmlSumInr% (_v1_A) (_v2_B) (((PSigma.fst (PSigma.snd _v6_right))
    ((PSigma.fst _v6_right) _v16_rightValue)))) = (xmlSumInr% (_v1_A) (_v2_B) (_v17_replacement)))) rfl _v16_rightValue ((And.left
    (PSigma.snd (PSigma.snd _v6_right))) _v16_rightValue)))))) (fun (_v23_value : (xmlCoproduct% (_v3_C) (_v4_D))) => (xmlSumRec%
    ((fun (_v28_choice : (xmlCoproduct% (_v3_C) (_v4_D))) => ((xmlSumElim% ((fun (_v29_leftValue : _v1_A) => (xmlSumInl% (_v3_C)
    (_v4_D) (((PSigma.fst _v5_left) _v29_leftValue))))) ((fun (_v30_rightValue : _v2_B) => (xmlSumInr% (_v3_C) (_v4_D)
    (((PSigma.fst _v6_right) _v30_rightValue))))) ((xmlSumElim% ((fun (_v31_leftValue : _v3_C) => (xmlSumInl% (_v1_A) (_v2_B)
    (((PSigma.fst (PSigma.snd _v5_left)) _v31_leftValue))))) ((fun (_v32_rightValue : _v4_D) => (xmlSumInr% (_v1_A) (_v2_B)
    (((PSigma.fst (PSigma.snd _v6_right)) _v32_rightValue))))) (_v28_choice)))) = _v28_choice))) (_v23_value) ((fun
    (_v24_leftValue : _v3_C) => (@Eq.ndrec _v3_C ((PSigma.fst _v5_left) ((PSigma.fst (PSigma.snd _v5_left)) _v24_leftValue)) (fun
    (_v25_replacement : _v3_C) => ((xmlSumInl% (_v3_C) (_v4_D) (((PSigma.fst _v5_left) ((PSigma.fst (PSigma.snd _v5_left))
    _v24_leftValue)))) = (xmlSumInl% (_v3_C) (_v4_D) (_v25_replacement)))) rfl _v24_leftValue ((And.right (PSigma.snd (PSigma.snd
    _v5_left))) _v24_leftValue)))) ((fun (_v26_rightValue : _v4_D) => (@Eq.ndrec _v4_D ((PSigma.fst _v6_right) ((PSigma.fst
    (PSigma.snd _v6_right)) _v26_rightValue)) (fun (_v27_replacement : _v4_D) => ((xmlSumInr% (_v3_C) (_v4_D) (((PSigma.fst
    _v6_right) ((PSigma.fst (PSigma.snd _v6_right)) _v26_rightValue)))) = (xmlSumInr% (_v3_C) (_v4_D) (_v27_replacement)))) rfl
    _v26_rightValue ((And.right (PSigma.snd (PSigma.snd _v6_right))) _v26_rightValue)))))))))

def finProductStepFrom (_v1_left : Nat) (_v2_right : Nat) (_v3_first : (Fin _v1_left)) (_v4_index : (Fin (Nat.succ _v2_right))) :
    (xmlCoproduct% ((PSigma (fun (_v5_first : (Fin _v1_left)) => (Fin _v2_right)))) ((Fin _v1_left))) :=
  (show (xmlCoproduct% ((PSigma (fun (_v6_first : (Fin _v1_left)) => (Fin _v2_right)))) ((Fin _v1_left))) from (match (generalizing := false) _v4_index with
| (Fin.fzero .(_v2_right)) => (xmlSumInr% ((PSigma (fun (_v8_first : (Fin _v1_left)) => (Fin _v2_right)))) ((Fin _v1_left)) (_v3_first))
| (Fin.fsucc .(_v2_right) _v10_previous) => (xmlSumInl% ((PSigma (fun (_v11_first : (Fin _v1_left)) => (Fin _v2_right)))) ((Fin _v1_left)) ((PSigma.mk _v3_first _v10_previous)))))

def finProductStepEquiv (_v1_left : Nat) (_v2_right : Nat) : (Equiv (xmlCoproduct% ((PSigma (fun (_v3_first : (Fin _v1_left)) =>
    (Fin _v2_right)))) ((Fin _v1_left))) (PSigma (fun (_v4_first : (Fin _v1_left)) => (Fin (Nat.succ _v2_right))))) :=
  (PSigma.mk (fun (_v6_value : (xmlCoproduct% ((PSigma (fun (_v5_first : (Fin _v1_left)) => (Fin _v2_right)))) ((Fin _v1_left))))
    => (xmlSumElim% ((fun (_v8_leftValue : (PSigma (fun (_v7_first : (Fin _v1_left)) => (Fin _v2_right)))) => (PSigma.mk
    (PSigma.fst _v8_leftValue) (Fin.fsucc _v2_right (PSigma.snd _v8_leftValue))))) ((fun (_v9_rightValue : (Fin _v1_left)) =>
    (PSigma.mk _v9_rightValue (Fin.fzero _v2_right)))) (_v6_value))) (PSigma.mk (fun (_v11_value : (PSigma (fun (_v10_first : (Fin
    _v1_left)) => (Fin (Nat.succ _v2_right))))) => (finProductStepFrom _v1_left _v2_right (PSigma.fst _v11_value) (PSigma.snd
    _v11_value))) (And.intro (fun (_v13_value : (xmlCoproduct% ((PSigma (fun (_v12_first : (Fin _v1_left)) => (Fin _v2_right))))
    ((Fin _v1_left)))) => (xmlSumRec% ((fun (_v18_choice : (xmlCoproduct% ((PSigma (fun (_v17_first : (Fin _v1_left)) => (Fin
    _v2_right)))) ((Fin _v1_left)))) => ((finProductStepFrom _v1_left _v2_right (PSigma.fst (xmlSumElim% ((fun (_v20_leftValue :
    (PSigma (fun (_v19_first : (Fin _v1_left)) => (Fin _v2_right)))) => (PSigma.mk (PSigma.fst _v20_leftValue) (Fin.fsucc
    _v2_right (PSigma.snd _v20_leftValue))))) ((fun (_v21_rightValue : (Fin _v1_left)) => (PSigma.mk _v21_rightValue (Fin.fzero
    _v2_right)))) (_v18_choice))) (PSigma.snd (xmlSumElim% ((fun (_v23_leftValue : (PSigma (fun (_v22_first : (Fin _v1_left)) =>
    (Fin _v2_right)))) => (PSigma.mk (PSigma.fst _v23_leftValue) (Fin.fsucc _v2_right (PSigma.snd _v23_leftValue))))) ((fun
    (_v24_rightValue : (Fin _v1_left)) => (PSigma.mk _v24_rightValue (Fin.fzero _v2_right)))) (_v18_choice)))) = _v18_choice)))
    (_v13_value) ((fun (_v15_leftValue : (PSigma (fun (_v14_first : (Fin _v1_left)) => (Fin _v2_right)))) => rfl)) ((fun
    (_v16_rightValue : (Fin _v1_left)) => rfl)))) (fun (_v26_value : (PSigma (fun (_v25_first : (Fin _v1_left)) => (Fin (Nat.succ
    _v2_right))))) => (((fun (_v41_typedFunction : (∀ (_v27_index : (Fin (Nat.succ _v2_right))), ((xmlSumElim% ((fun
    (_v29_leftValue : (PSigma (fun (_v28_first : (Fin _v1_left)) => (Fin _v2_right)))) => ((fun (_v31_productPair : (PSigma (fun
    (_v30_first : (Fin _v1_left)) => (Fin (Nat.succ _v2_right))))) => _v31_productPair) (PSigma.mk (PSigma.fst _v29_leftValue)
    (Fin.fsucc _v2_right (PSigma.snd _v29_leftValue)))))) ((fun (_v32_rightValue : (Fin _v1_left)) => ((fun (_v34_productPair :
    (PSigma (fun (_v33_first : (Fin _v1_left)) => (Fin (Nat.succ _v2_right))))) => _v34_productPair) (PSigma.mk _v32_rightValue
    (Fin.fzero _v2_right))))) ((finProductStepFrom _v1_left _v2_right (PSigma.fst ((fun (_v36_productPair : (PSigma (fun
    (_v35_first : (Fin _v1_left)) => (Fin (Nat.succ _v2_right))))) => _v36_productPair) (PSigma.mk (PSigma.fst _v26_value)
    _v27_index))) (PSigma.snd ((fun (_v38_productPair : (PSigma (fun (_v37_first : (Fin _v1_left)) => (Fin (Nat.succ
    _v2_right))))) => _v38_productPair) (PSigma.mk (PSigma.fst _v26_value) _v27_index)))))) = ((fun (_v40_productPair : (PSigma
    (fun (_v39_first : (Fin _v1_left)) => (Fin (Nat.succ _v2_right))))) => _v40_productPair) (PSigma.mk (PSigma.fst _v26_value)
    _v27_index))))) => _v41_typedFunction) (fun (_v42_index : (Fin (Nat.succ _v2_right))) => (show ((xmlSumElim% ((fun
    (_v44_leftValue : (PSigma (fun (_v43_first : (Fin _v1_left)) => (Fin _v2_right)))) => ((fun (_v46_productPair : (PSigma (fun
    (_v45_first : (Fin _v1_left)) => (Fin (Nat.succ _v2_right))))) => _v46_productPair) (PSigma.mk (PSigma.fst _v44_leftValue)
    (Fin.fsucc _v2_right (PSigma.snd _v44_leftValue)))))) ((fun (_v47_rightValue : (Fin _v1_left)) => ((fun (_v49_productPair :
    (PSigma (fun (_v48_first : (Fin _v1_left)) => (Fin (Nat.succ _v2_right))))) => _v49_productPair) (PSigma.mk _v47_rightValue
    (Fin.fzero _v2_right))))) ((finProductStepFrom _v1_left _v2_right (PSigma.fst ((fun (_v51_productPair : (PSigma (fun
    (_v50_first : (Fin _v1_left)) => (Fin (Nat.succ _v2_right))))) => _v51_productPair) (PSigma.mk (PSigma.fst _v26_value)
    _v42_index))) (PSigma.snd ((fun (_v53_productPair : (PSigma (fun (_v52_first : (Fin _v1_left)) => (Fin (Nat.succ
    _v2_right))))) => _v53_productPair) (PSigma.mk (PSigma.fst _v26_value) _v42_index)))))) = ((fun (_v55_productPair : (PSigma
    (fun (_v54_first : (Fin _v1_left)) => (Fin (Nat.succ _v2_right))))) => _v55_productPair) (PSigma.mk (PSigma.fst _v26_value)
    _v42_index))) from (match (generalizing := false) _v42_index with
| (Fin.fzero .(_v2_right)) => rfl
| (Fin.fsucc .(_v2_right) _v58_previous) => rfl)))) (PSigma.snd _v26_value))))))

universe u36_0
def finZeroElim (_v1_A : Sort u36_0) (_v2_index : (Fin Nat.zero)) : _v1_A :=
  (show _v1_A from (nomatch _v2_index))

def finSumJoin (_v1_left : Nat) (_v2_right : Nat) (_v3_value : (xmlCoproduct% ((Fin _v1_left)) ((Fin _v2_right)))) : (Fin (add _v1_left _v2_right)) :=
  (show (Fin (add _v1_left _v2_right)) from (match _v2_right with
| (Nat.zero) => (xmlSumElim% ((fun (_v4_leftValue : (Fin _v1_left)) => _v4_leftValue)) ((fun (_v5_rightValue : (Fin Nat.zero)) =>
    (finZeroElim (Fin (add _v1_left Nat.zero)) _v5_rightValue))) (_v3_value))
| (Nat.succ _v6_previous) => (xmlSumElim% ((fun (_v7_leftValue : (Fin _v1_left)) => (Fin.fsucc (add _v1_left _v6_previous)
    (finSumJoin _v1_left _v6_previous (xmlSumInl% ((Fin _v1_left)) ((Fin _v6_previous)) (_v7_leftValue)))))) ((fun (_v8_rightValue
    : (Fin (Nat.succ _v6_previous))) => (show (Fin (add _v1_left (Nat.succ _v6_previous))) from (match (generalizing := false)
    _v8_rightValue with
| (Fin.fzero .(_v6_previous)) => (Fin.fzero (add _v1_left _v6_previous))
| (Fin.fsucc .(_v6_previous) _v11_previous) => (Fin.fsucc (add _v1_left _v6_previous) (finSumJoin _v1_left _v6_previous
    (xmlSumInr% ((Fin _v1_left)) ((Fin _v6_previous)) (_v11_previous)))))))) (_v3_value))))
termination_by structural _v2_right

def finSuccessorView (_v1_bound : Nat) (_v2_index : (Fin (Nat.succ _v1_bound))) : (xmlCoproduct% (((Fin.fzero _v1_bound) =
    _v2_index)) ((PSigma (fun (_v3_previous : (Fin _v1_bound)) => ((Fin.fsucc _v1_bound _v3_previous) = _v2_index))))) :=
  (@Fin.rec (fun (_v4_eliminatedBound : Nat) (_v5_eliminatedIndex : (Fin _v4_eliminatedBound)) => ((@dttRec_Nat (fun
    (_v6_motiveNatural : Nat) => (∀ (_v7_motiveIndex : (Fin _v6_motiveNatural)), Type)) (fun (_v8_emptyIndex : (Fin Nat.zero)) =>
    (Fin Nat.zero)) (fun (_v9_previousBound : Nat) => (fun (_v11_previousFamily : (∀ (_v10_previousIndex : (Fin
    _v9_previousBound)), Type)) => (fun (_v12_successorIndex : (Fin (Nat.succ _v9_previousBound))) => (xmlCoproduct% (((Fin.fzero
    _v9_previousBound) = _v12_successorIndex)) ((PSigma (fun (_v13_previous : (Fin _v9_previousBound)) => ((Fin.fsucc
    _v9_previousBound _v13_previous) = _v12_successorIndex)))))))) _v4_eliminatedBound) _v5_eliminatedIndex)) (fun (_v14_zeroBound
    : Nat) => (xmlSumInl% (((Fin.fzero _v14_zeroBound) = (Fin.fzero _v14_zeroBound))) ((PSigma (fun (_v15_previous : (Fin
    _v14_zeroBound)) => ((Fin.fsucc _v14_zeroBound _v15_previous) = (Fin.fzero _v14_zeroBound))))) (rfl))) (fun
    (_v16_successorBound : Nat) => (fun (_v17_predecessor : (Fin _v16_successorBound)) => (fun (_v26_induction : ((@dttRec_Nat
    (fun (_v18_motiveNatural : Nat) => (∀ (_v19_motiveIndex : (Fin _v18_motiveNatural)), Type)) (fun (_v20_emptyIndex : (Fin
    Nat.zero)) => (Fin Nat.zero)) (fun (_v21_previousBound : Nat) => (fun (_v23_previousFamily : (∀ (_v22_previousIndex : (Fin
    _v21_previousBound)), Type)) => (fun (_v24_successorIndex : (Fin (Nat.succ _v21_previousBound))) => (xmlCoproduct%
    (((Fin.fzero _v21_previousBound) = _v24_successorIndex)) ((PSigma (fun (_v25_previous : (Fin _v21_previousBound)) =>
    ((Fin.fsucc _v21_previousBound _v25_previous) = _v24_successorIndex)))))))) _v16_successorBound) _v17_predecessor)) =>
    (xmlSumInr% (((Fin.fzero _v16_successorBound) = (Fin.fsucc _v16_successorBound _v17_predecessor))) ((PSigma (fun
    (_v27_previous : (Fin _v16_successorBound)) => ((Fin.fsucc _v16_successorBound _v27_previous) = (Fin.fsucc _v16_successorBound
    _v17_predecessor))))) ((PSigma.mk _v17_predecessor rfl)))))) (Nat.succ _v1_bound) _v2_index)

def pred (_v1_n : Nat) : Nat :=
  (show Nat from (match _v1_n with
| (Nat.zero) => Nat.zero
| (Nat.succ _v2_previous) => _v2_previous))

def finView (_v1_bound : Nat) (_v2_index : (Fin _v1_bound)) : (xmlCoproduct% (Unit) ((Fin (pred _v1_bound)))) :=
  (show (xmlCoproduct% (Unit) ((Fin (pred _v1_bound)))) from (match (generalizing := false) _v2_index with
| (Fin.fzero _v3_zero_bound) => (xmlSumInl% (Unit) ((Fin _v3_zero_bound)) (Unit.unit))
| (Fin.fsucc _v4_succ_bound _v5_previous) => (xmlSumInr% (Unit) ((Fin _v4_succ_bound)) (_v5_previous))))

def finSumSplit (_v1_left : Nat) (_v2_right : Nat) (_v3_index : (Fin (add _v1_left _v2_right))) : (xmlCoproduct% ((Fin _v1_left)) ((Fin _v2_right))) :=
  (show (xmlCoproduct% ((Fin _v1_left)) ((Fin _v2_right))) from (match _v2_right with
| (Nat.zero) => (xmlSumInl% ((Fin _v1_left)) ((Fin Nat.zero)) (_v3_index))
| (Nat.succ _v4_previous) => (((fun (_v6_typedFunction : (∀ (_v5_index : (Fin (add _v1_left (Nat.succ _v4_previous)))),
    (xmlCoproduct% ((Fin _v1_left)) ((Fin (Nat.succ _v4_previous)))))) => _v6_typedFunction) (fun (_v7_index : (Fin (add _v1_left
    (Nat.succ _v4_previous)))) => (xmlSumElim% ((fun (_v8_split_zero : Unit) => (xmlSumInr% ((Fin _v1_left)) ((Fin (Nat.succ
    _v4_previous))) ((Fin.fzero _v4_previous))))) ((fun (_v9_split_tail : (Fin (pred (add _v1_left (Nat.succ _v4_previous))))) =>
    (xmlSumElim% ((fun (_v10_leftValue : (Fin _v1_left)) => (xmlSumInl% ((Fin _v1_left)) ((Fin (Nat.succ _v4_previous)))
    (_v10_leftValue)))) ((fun (_v11_rightValue : (Fin _v4_previous)) => (xmlSumInr% ((Fin _v1_left)) ((Fin (Nat.succ
    _v4_previous))) ((Fin.fsucc _v4_previous _v11_rightValue))))) ((finSumSplit _v1_left _v4_previous _v9_split_tail)))))
    ((finView (add _v1_left (Nat.succ _v4_previous)) _v7_index))))) _v3_index)))
termination_by structural _v2_right

theorem finSumJoinSplit (_v1_left : Nat) (_v2_right : Nat) (_v3_index : (Fin (add _v1_left _v2_right))) : ((finSumJoin _v1_left
    _v2_right (finSumSplit _v1_left _v2_right _v3_index)) = _v3_index) :=
  ((@dttRec_Nat (fun (_v4_bound : Nat) => ((∀ (_v5_index : (Fin (add _v1_left _v4_bound))), ((finSumJoin _v1_left _v4_bound
    (finSumSplit _v1_left _v4_bound _v5_index)) = _v5_index)) : Prop)) (fun (_v6_index : (Fin (add _v1_left Nat.zero))) => rfl)
    (fun (_v7_previous : Nat) => (fun (_v9_induction : ((∀ (_v8_index : (Fin (add _v1_left _v7_previous))), ((finSumJoin _v1_left
    _v7_previous (finSumSplit _v1_left _v7_previous _v8_index)) = _v8_index)) : Prop)) => (fun (_v10_index : (Fin (add _v1_left
    (Nat.succ _v7_previous)))) => (xmlSumElim% ((fun (_v11_zeroReconstruction : ((Fin.fzero (add _v1_left _v7_previous)) =
    _v10_index)) => (@Eq.ndrec (Fin (Nat.succ (add _v1_left _v7_previous))) (Fin.fzero (add _v1_left _v7_previous)) (fun
    (_v12_replacement : (Fin (Nat.succ (add _v1_left _v7_previous)))) => (@Eq (Fin (Nat.succ (add _v1_left _v7_previous)))
    (finSumJoin _v1_left (Nat.succ _v7_previous) (finSumSplit _v1_left (Nat.succ _v7_previous) _v12_replacement))
    _v12_replacement)) rfl _v10_index _v11_zeroReconstruction))) ((fun (_v14_successorReconstruction : (PSigma (fun (_v13_previous
    : (Fin (add _v1_left _v7_previous))) => ((Fin.fsucc (add _v1_left _v7_previous) _v13_previous) = _v10_index)))) => (@Eq.ndrec
    (Fin (Nat.succ (add _v1_left _v7_previous))) (Fin.fsucc (add _v1_left _v7_previous) (PSigma.fst _v14_successorReconstruction))
    (fun (_v15_replacement : (Fin (Nat.succ (add _v1_left _v7_previous)))) => (@Eq (Fin (Nat.succ (add _v1_left _v7_previous)))
    (finSumJoin _v1_left (Nat.succ _v7_previous) (finSumSplit _v1_left (Nat.succ _v7_previous) _v15_replacement))
    _v15_replacement)) ((xmlSumRec% ((fun (_v22_choice : (xmlCoproduct% ((Fin _v1_left)) ((Fin _v7_previous)))) => ((∀
    (_v23_equality : ((finSumJoin _v1_left _v7_previous _v22_choice) = (PSigma.fst _v14_successorReconstruction))), ((finSumJoin
    _v1_left (Nat.succ _v7_previous) (xmlSumElim% ((fun (_v24_leftValue : (Fin _v1_left)) => (xmlSumInl% ((Fin _v1_left)) ((Fin
    (Nat.succ _v7_previous))) (_v24_leftValue)))) ((fun (_v25_rightValue : (Fin _v7_previous)) => (xmlSumInr% ((Fin _v1_left))
    ((Fin (Nat.succ _v7_previous))) ((Fin.fsucc _v7_previous _v25_rightValue))))) (_v22_choice))) = (Fin.fsucc (add _v1_left
    _v7_previous) (PSigma.fst _v14_successorReconstruction)))) : Prop))) ((finSumSplit _v1_left _v7_previous (PSigma.fst
    _v14_successorReconstruction))) ((fun (_v16_leftValue : (Fin _v1_left)) => (fun (_v17_equality : ((finSumJoin _v1_left
    _v7_previous (xmlSumInl% ((Fin _v1_left)) ((Fin _v7_previous)) (_v16_leftValue))) = (PSigma.fst
    _v14_successorReconstruction))) => (@Eq.ndrec (Fin (add _v1_left _v7_previous)) (finSumJoin _v1_left _v7_previous (xmlSumInl%
    ((Fin _v1_left)) ((Fin _v7_previous)) (_v16_leftValue))) (fun (_v18_replacement : (Fin (add _v1_left _v7_previous))) =>
    ((Fin.fsucc (add _v1_left _v7_previous) (finSumJoin _v1_left _v7_previous (xmlSumInl% ((Fin _v1_left)) ((Fin _v7_previous))
    (_v16_leftValue)))) = (Fin.fsucc (add _v1_left _v7_previous) _v18_replacement))) rfl (PSigma.fst _v14_successorReconstruction)
    _v17_equality)))) ((fun (_v19_rightValue : (Fin _v7_previous)) => (fun (_v20_equality : ((finSumJoin _v1_left _v7_previous
    (xmlSumInr% ((Fin _v1_left)) ((Fin _v7_previous)) (_v19_rightValue))) = (PSigma.fst _v14_successorReconstruction))) =>
    (@Eq.ndrec (Fin (add _v1_left _v7_previous)) (finSumJoin _v1_left _v7_previous (xmlSumInr% ((Fin _v1_left)) ((Fin
    _v7_previous)) (_v19_rightValue))) (fun (_v21_replacement : (Fin (add _v1_left _v7_previous))) => ((Fin.fsucc (add _v1_left
    _v7_previous) (finSumJoin _v1_left _v7_previous (xmlSumInr% ((Fin _v1_left)) ((Fin _v7_previous)) (_v19_rightValue)))) =
    (Fin.fsucc (add _v1_left _v7_previous) _v21_replacement))) rfl (PSigma.fst _v14_successorReconstruction) _v20_equality)))))
    (_v9_induction (PSigma.fst _v14_successorReconstruction))) _v10_index (PSigma.snd _v14_successorReconstruction))))
    ((finSuccessorView (add _v1_left _v7_previous) _v10_index)))))) _v2_right) _v3_index)

theorem finSumSplitJoin (_v1_left : Nat) (_v2_right : Nat) (_v3_value : (xmlCoproduct% ((Fin _v1_left)) ((Fin _v2_right)))) :
    ((finSumSplit _v1_left _v2_right (finSumJoin _v1_left _v2_right _v3_value)) = _v3_value) :=
  ((@dttRec_Nat (fun (_v4_bound : Nat) => ((∀ (_v5_value : (xmlCoproduct% ((Fin _v1_left)) ((Fin _v4_bound)))), ((finSumSplit
    _v1_left _v4_bound (finSumJoin _v1_left _v4_bound _v5_value)) = _v5_value)) : Prop)) (fun (_v6_value : (xmlCoproduct% ((Fin
    _v1_left)) ((Fin Nat.zero)))) => (xmlSumRec% ((fun (_v9_choice : (xmlCoproduct% ((Fin _v1_left)) ((Fin Nat.zero)))) =>
    ((finSumSplit _v1_left Nat.zero (finSumJoin _v1_left Nat.zero _v9_choice)) = _v9_choice))) (_v6_value) ((fun (_v7_leftValue :
    (Fin _v1_left)) => rfl)) ((fun (_v8_rightValue : (Fin Nat.zero)) => (@Empty.elim ((finSumSplit _v1_left Nat.zero (finSumJoin
    _v1_left Nat.zero (xmlSumInr% ((Fin _v1_left)) ((Fin Nat.zero)) (_v8_rightValue)))) = (xmlSumInr% ((Fin _v1_left)) ((Fin
    Nat.zero)) (_v8_rightValue))) (finZeroElim Empty _v8_rightValue)))))) (fun (_v10_previous : Nat) => (fun (_v12_induction : ((∀
    (_v11_value : (xmlCoproduct% ((Fin _v1_left)) ((Fin _v10_previous)))), ((finSumSplit _v1_left _v10_previous (finSumJoin
    _v1_left _v10_previous _v11_value)) = _v11_value)) : Prop)) => (fun (_v13_value : (xmlCoproduct% ((Fin _v1_left)) ((Fin
    (Nat.succ _v10_previous))))) => (xmlSumRec% ((fun (_v31_choice : (xmlCoproduct% ((Fin _v1_left)) ((Fin (Nat.succ
    _v10_previous))))) => ((finSumSplit _v1_left (Nat.succ _v10_previous) (finSumJoin _v1_left (Nat.succ _v10_previous)
    _v31_choice)) = _v31_choice))) (_v13_value) ((fun (_v14_leftValue : (Fin _v1_left)) => (@Eq.ndrec (xmlCoproduct% ((Fin
    _v1_left)) ((Fin _v10_previous))) (finSumSplit _v1_left _v10_previous (finSumJoin _v1_left _v10_previous (xmlSumInl% ((Fin
    _v1_left)) ((Fin _v10_previous)) (_v14_leftValue)))) (fun (_v15_replacement : (xmlCoproduct% ((Fin _v1_left)) ((Fin
    _v10_previous)))) => ((xmlSumElim% ((fun (_v16_leftValue : (Fin _v1_left)) => (xmlSumInl% ((Fin _v1_left)) ((Fin (Nat.succ
    _v10_previous))) (_v16_leftValue)))) ((fun (_v17_rightValue : (Fin _v10_previous)) => (xmlSumInr% ((Fin _v1_left)) ((Fin
    (Nat.succ _v10_previous))) ((Fin.fsucc _v10_previous _v17_rightValue))))) ((finSumSplit _v1_left _v10_previous (finSumJoin
    _v1_left _v10_previous (xmlSumInl% ((Fin _v1_left)) ((Fin _v10_previous)) (_v14_leftValue)))))) = (xmlSumElim% ((fun
    (_v18_leftValue : (Fin _v1_left)) => (xmlSumInl% ((Fin _v1_left)) ((Fin (Nat.succ _v10_previous))) (_v18_leftValue)))) ((fun
    (_v19_rightValue : (Fin _v10_previous)) => (xmlSumInr% ((Fin _v1_left)) ((Fin (Nat.succ _v10_previous))) ((Fin.fsucc
    _v10_previous _v19_rightValue))))) (_v15_replacement)))) rfl (xmlSumInl% ((Fin _v1_left)) ((Fin _v10_previous))
    (_v14_leftValue)) (_v12_induction (xmlSumInl% ((Fin _v1_left)) ((Fin _v10_previous)) (_v14_leftValue)))))) ((fun
    (_v20_rightValue : (Fin (Nat.succ _v10_previous))) => (xmlSumElim% ((fun (_v21_zeroEquality : ((Fin.fzero _v10_previous) =
    _v20_rightValue)) => (@Eq.ndrec (Fin (Nat.succ _v10_previous)) (Fin.fzero _v10_previous) (fun (_v22_transportedIndex : (Fin
    (Nat.succ _v10_previous))) => ((finSumSplit _v1_left (Nat.succ _v10_previous) (finSumJoin _v1_left (Nat.succ _v10_previous)
    (xmlSumInr% ((Fin _v1_left)) ((Fin (Nat.succ _v10_previous))) (_v22_transportedIndex)))) = (xmlSumInr% ((Fin _v1_left)) ((Fin
    (Nat.succ _v10_previous))) (_v22_transportedIndex)))) rfl _v20_rightValue _v21_zeroEquality))) ((fun (_v24_successorWitness :
    (PSigma (fun (_v23_previousIndex : (Fin _v10_previous)) => ((Fin.fsucc _v10_previous _v23_previousIndex) = _v20_rightValue))))
    => (@Eq.ndrec (Fin (Nat.succ _v10_previous)) (Fin.fsucc _v10_previous (PSigma.fst _v24_successorWitness)) (fun
    (_v25_transportedIndex : (Fin (Nat.succ _v10_previous))) => ((finSumSplit _v1_left (Nat.succ _v10_previous) (finSumJoin
    _v1_left (Nat.succ _v10_previous) (xmlSumInr% ((Fin _v1_left)) ((Fin (Nat.succ _v10_previous))) (_v25_transportedIndex)))) =
    (xmlSumInr% ((Fin _v1_left)) ((Fin (Nat.succ _v10_previous))) (_v25_transportedIndex)))) (@Eq.ndrec (xmlCoproduct% ((Fin
    _v1_left)) ((Fin _v10_previous))) (finSumSplit _v1_left _v10_previous (finSumJoin _v1_left _v10_previous (xmlSumInr% ((Fin
    _v1_left)) ((Fin _v10_previous)) ((PSigma.fst _v24_successorWitness))))) (fun (_v26_replacement : (xmlCoproduct% ((Fin
    _v1_left)) ((Fin _v10_previous)))) => ((xmlSumElim% ((fun (_v27_leftValue : (Fin _v1_left)) => (xmlSumInl% ((Fin _v1_left))
    ((Fin (Nat.succ _v10_previous))) (_v27_leftValue)))) ((fun (_v28_rightValue : (Fin _v10_previous)) => (xmlSumInr% ((Fin
    _v1_left)) ((Fin (Nat.succ _v10_previous))) ((Fin.fsucc _v10_previous _v28_rightValue))))) ((finSumSplit _v1_left
    _v10_previous (finSumJoin _v1_left _v10_previous (xmlSumInr% ((Fin _v1_left)) ((Fin _v10_previous)) ((PSigma.fst
    _v24_successorWitness))))))) = (xmlSumElim% ((fun (_v29_leftValue : (Fin _v1_left)) => (xmlSumInl% ((Fin _v1_left)) ((Fin
    (Nat.succ _v10_previous))) (_v29_leftValue)))) ((fun (_v30_rightValue : (Fin _v10_previous)) => (xmlSumInr% ((Fin _v1_left))
    ((Fin (Nat.succ _v10_previous))) ((Fin.fsucc _v10_previous _v30_rightValue))))) (_v26_replacement)))) rfl (xmlSumInr% ((Fin
    _v1_left)) ((Fin _v10_previous)) ((PSigma.fst _v24_successorWitness))) (_v12_induction (xmlSumInr% ((Fin _v1_left)) ((Fin
    _v10_previous)) ((PSigma.fst _v24_successorWitness))))) _v20_rightValue (PSigma.snd _v24_successorWitness))))
    ((finSuccessorView _v10_previous _v20_rightValue))))))))) _v2_right) _v3_value)

def finSumEquiv (_v1_left : Nat) (_v2_right : Nat) : (Equiv (Fin (add _v1_left _v2_right)) (xmlCoproduct% ((Fin _v1_left)) ((Fin _v2_right)))) :=
  (PSigma.mk (fun (_v3_index : (Fin (add _v1_left _v2_right))) => (finSumSplit _v1_left _v2_right _v3_index)) (PSigma.mk (fun
    (_v4_value : (xmlCoproduct% ((Fin _v1_left)) ((Fin _v2_right)))) => (finSumJoin _v1_left _v2_right _v4_value)) (And.intro (fun
    (_v5_index : (Fin (add _v1_left _v2_right))) => (finSumJoinSplit _v1_left _v2_right _v5_index)) (fun (_v6_value :
    (xmlCoproduct% ((Fin _v1_left)) ((Fin _v2_right)))) => (finSumSplitJoin _v1_left _v2_right _v6_value)))))

def finProductEquiv (_v1_left : Nat) (_v2_right : Nat) : (Equiv (Fin (mul _v1_left _v2_right)) (PSigma (fun (_v3_first : (Fin _v1_left)) => (Fin _v2_right)))) :=
  (@dttRec_Nat (fun (_v4_bound : Nat) => (Equiv (Fin (mul _v1_left _v4_bound)) (PSigma (fun (_v5_first : (Fin _v1_left)) => (Fin
    _v4_bound))))) (PSigma.mk (fun (_v6_index : (Fin Nat.zero)) => (finZeroElim (PSigma (fun (_v7_first : (Fin _v1_left)) => (Fin
    Nat.zero))) _v6_index)) (PSigma.mk (fun (_v9_value : (PSigma (fun (_v8_first : (Fin _v1_left)) => (Fin Nat.zero)))) =>
    (PSigma.snd _v9_value)) (And.intro (fun (_v10_index : (Fin Nat.zero)) => (@Empty.elim (((fun (_v12_value : (PSigma (fun
    (_v11_first : (Fin _v1_left)) => (Fin Nat.zero)))) => (PSigma.snd _v12_value)) ((fun (_v13_index : (Fin Nat.zero)) =>
    (finZeroElim (PSigma (fun (_v14_first : (Fin _v1_left)) => (Fin Nat.zero))) _v13_index)) _v10_index)) = _v10_index)
    (finZeroElim Empty _v10_index))) (fun (_v16_value : (PSigma (fun (_v15_first : (Fin _v1_left)) => (Fin Nat.zero)))) =>
    (@Empty.elim (((fun (_v17_index : (Fin Nat.zero)) => (finZeroElim (PSigma (fun (_v18_first : (Fin _v1_left)) => (Fin
    Nat.zero))) _v17_index)) (PSigma.snd _v16_value)) = _v16_value) (finZeroElim Empty (PSigma.snd _v16_value))))))) (fun
    (_v19_previous : Nat) => (fun (_v21_induction : (Equiv (Fin (mul _v1_left _v19_previous)) (PSigma (fun (_v20_first : (Fin
    _v1_left)) => (Fin _v19_previous))))) => (equivCompose (Fin (add (mul _v1_left _v19_previous) _v1_left)) (xmlCoproduct% ((Fin
    (mul _v1_left _v19_previous))) ((Fin _v1_left))) (PSigma (fun (_v22_first : (Fin _v1_left)) => (Fin (Nat.succ
    _v19_previous)))) (finSumEquiv (mul _v1_left _v19_previous) _v1_left) (equivCompose (xmlCoproduct% ((Fin (mul _v1_left
    _v19_previous))) ((Fin _v1_left))) (xmlCoproduct% ((PSigma (fun (_v23_first : (Fin _v1_left)) => (Fin _v19_previous)))) ((Fin
    _v1_left))) (PSigma (fun (_v24_first : (Fin _v1_left)) => (Fin (Nat.succ _v19_previous)))) (equivSum (Fin (mul _v1_left
    _v19_previous)) (Fin _v1_left) (PSigma (fun (_v25_first : (Fin _v1_left)) => (Fin _v19_previous))) (Fin _v1_left)
    _v21_induction (equivIdentity (Fin _v1_left) Unit.unit)) (finProductStepEquiv _v1_left _v19_previous))))) _v2_right)

theorem succ_add (_v1_m : Nat) (_v2_n : Nat) : ((add (Nat.succ _v1_m) _v2_n) = (Nat.succ (add _v1_m _v2_n))) :=
  (@dttRec_Nat (fun (_v3_value : Nat) => ((add (Nat.succ _v1_m) _v3_value) = (Nat.succ (add _v1_m _v3_value)))) rfl (fun
    (_v4_previous : Nat) => (fun (_v5_induction : ((add (Nat.succ _v1_m) _v4_previous) = (Nat.succ (add _v1_m _v4_previous)))) =>
    (@Eq.ndrec Nat (add (Nat.succ _v1_m) _v4_previous) (fun (_v6_replacement : Nat) => ((Nat.succ (add (Nat.succ _v1_m)
    _v4_previous)) = (Nat.succ _v6_replacement))) rfl (Nat.succ (add _v1_m _v4_previous)) _v5_induction))) _v2_n)

theorem zero_add (_v1_n : Nat) : ((add Nat.zero _v1_n) = _v1_n) :=
  (@dttRec_Nat (fun (_v2_value : Nat) => ((add Nat.zero _v2_value) = _v2_value)) rfl (fun (_v3_previous : Nat) => (fun
    (_v4_induction : ((add Nat.zero _v3_previous) = _v3_previous)) => (@Eq.ndrec Nat (add Nat.zero _v3_previous) (fun
    (_v5_replacement : Nat) => ((Nat.succ (add Nat.zero _v3_previous)) = (Nat.succ _v5_replacement))) rfl _v3_previous
    _v4_induction))) _v1_n)

theorem add_comm (_v1_m : Nat) (_v2_n : Nat) : ((add _v1_m _v2_n) = (add _v2_n _v1_m)) :=
  (@dttRec_Nat (fun (_v3_value : Nat) => ((add _v1_m _v3_value) = (add _v3_value _v1_m))) (@Eq.ndrec Nat (add Nat.zero _v1_m) (fun
    (_v4_replacement : Nat) => (@Eq Nat _v4_replacement (add Nat.zero _v1_m))) rfl _v1_m (zero_add _v1_m)) (fun (_v5_previous :
    Nat) => (fun (_v6_induction : ((add _v1_m _v5_previous) = (add _v5_previous _v1_m))) => (@Eq.ndrec Nat (Nat.succ (add
    _v5_previous _v1_m)) (fun (_v7_replacement : Nat) => (@Eq Nat (Nat.succ (add _v1_m _v5_previous)) _v7_replacement)) (@Eq.ndrec
    Nat (add _v1_m _v5_previous) (fun (_v8_replacement : Nat) => (@Eq Nat (Nat.succ (add _v1_m _v5_previous)) (Nat.succ
    _v8_replacement))) rfl (add _v5_previous _v1_m) _v6_induction) (add (Nat.succ _v5_previous) _v1_m) (@Eq.ndrec Nat (add
    (Nat.succ _v5_previous) _v1_m) (fun (_v9_replacement : Nat) => (@Eq Nat _v9_replacement (add (Nat.succ _v5_previous) _v1_m)))
    rfl (Nat.succ (add _v5_previous _v1_m)) (succ_add _v5_previous _v1_m))))) _v2_n)

def finValue (_v1_bound : Nat) (_v2_index : (Fin _v1_bound)) : Nat :=
  (@Fin.rec (fun (_v3_bound : Nat) (_v4_index : (Fin _v3_bound)) => Nat) (fun (_v5_bound : Nat) => Nat.zero) (fun (_v6_bound :
    Nat) => (fun (_v7_previous : (Fin _v6_bound)) => (fun (_v8_induction : Nat) => (Nat.succ _v8_induction)))) _v1_bound
    _v2_index)

theorem natSucc_injective (_v1_left : Nat) (_v2_right : Nat) (_v3_equality : ((Nat.succ _v1_left) = (Nat.succ _v2_right))) : (_v1_left = _v2_right) :=
  (@Eq.ndrec Nat (Nat.succ _v1_left) (fun (_v4_replacement : Nat) => ((pred (Nat.succ _v1_left)) = (pred _v4_replacement))) rfl (Nat.succ _v2_right) _v3_equality)

theorem natSucc_ne_zero (_v1_n : Nat) (_v2_equality : ((Nat.succ _v1_n) = Nat.zero)) : False :=
  (@Eq.ndrec Nat (Nat.succ _v1_n) (fun (_v3_replacement : Nat) => (@dttRec_Nat (fun (_v4_value : Nat) => Prop) False (fun
    (_v5_previous : Nat) => (fun (_v6_induction : Prop) => True)) _v3_replacement)) True.intro Nat.zero _v2_equality)

theorem finValue_injective (_v1_bound : Nat) (_v2_left : (Fin _v1_bound)) (_v3_right : (Fin _v1_bound)) (_v4_equality : ((finValue
    _v1_bound _v2_left) = (finValue _v1_bound _v3_right))) : (_v2_left = _v3_right) :=
  ((@Fin.rec (fun (_v5_bound : Nat) (_v6_index : (Fin _v5_bound)) => ((∀ (_v7_right : (Fin _v5_bound)), ((((finValue _v5_bound
    _v6_index) = (finValue _v5_bound _v7_right)) → (_v6_index = _v7_right)) : Prop)) : Prop)) (fun (_v8_bound : Nat) => (fun
    (_v9_right : (Fin (Nat.succ _v8_bound))) => (show ((((finValue (Nat.succ _v8_bound) (Fin.fzero _v8_bound)) = (finValue
    (Nat.succ _v8_bound) _v9_right)) → ((Fin.fzero _v8_bound) = _v9_right)) : Prop) from (match (generalizing := false) _v9_right
    with
| (Fin.fzero .(_v8_bound)) => (fun (_v11_equality : (Nat.zero = Nat.zero)) => rfl)
| (Fin.fsucc .(_v8_bound) _v13_previous) => (fun (_v14_equality : (Nat.zero = (Nat.succ (finValue _v8_bound _v13_previous)))) =>
    (@False.elim ((Fin.fzero _v8_bound) = (Fin.fsucc _v8_bound _v13_previous)) (natSucc_ne_zero (finValue _v8_bound _v13_previous)
    (@Eq.ndrec Nat Nat.zero (fun (_v15_replacement : Nat) => (@Eq Nat _v15_replacement Nat.zero)) rfl (Nat.succ (finValue
    _v8_bound _v13_previous)) _v14_equality)))))))) (fun (_v16_bound : Nat) => (fun (_v17_previous : (Fin _v16_bound)) => (fun
    (_v19_induction : ((∀ (_v18_right : (Fin _v16_bound)), ((((finValue _v16_bound _v17_previous) = (finValue _v16_bound
    _v18_right)) → (_v17_previous = _v18_right)) : Prop)) : Prop)) => (fun (_v20_right : (Fin (Nat.succ _v16_bound))) => (show
    ((((finValue (Nat.succ _v16_bound) (Fin.fsucc _v16_bound _v17_previous)) = (finValue (Nat.succ _v16_bound) _v20_right)) →
    ((Fin.fsucc _v16_bound _v17_previous) = _v20_right)) : Prop) from (match (generalizing := false) _v20_right with
| (Fin.fzero .(_v16_bound)) => (fun (_v22_equality : ((Nat.succ (finValue _v16_bound _v17_previous)) = Nat.zero)) => (@False.elim
    ((Fin.fsucc _v16_bound _v17_previous) = (Fin.fzero _v16_bound)) (natSucc_ne_zero (finValue _v16_bound _v17_previous)
    _v22_equality)))
| (Fin.fsucc .(_v16_bound) _v24_previous) => (fun (_v25_equality : ((Nat.succ (finValue _v16_bound _v17_previous)) = (Nat.succ
    (finValue _v16_bound _v24_previous)))) => (@Eq.ndrec (Fin _v16_bound) _v17_previous (fun (_v26_replacement : (Fin _v16_bound))
    => ((Fin.fsucc _v16_bound _v17_previous) = (Fin.fsucc _v16_bound _v26_replacement))) rfl _v24_previous (_v19_induction
    _v24_previous (natSucc_injective (finValue _v16_bound _v17_previous) (finValue _v16_bound _v24_previous)
    _v25_equality)))))))))) _v1_bound _v2_left) _v3_right _v4_equality)

theorem add_assoc (_v1_a : Nat) (_v2_b : Nat) (_v3_c : Nat) : ((add (add _v1_a _v2_b) _v3_c) = (add _v1_a (add _v2_b _v3_c))) :=
  (@dttRec_Nat (fun (_v4_value : Nat) => ((add (add _v1_a _v2_b) _v4_value) = (add _v1_a (add _v2_b _v4_value)))) rfl (fun
    (_v5_previous : Nat) => (fun (_v6_induction : ((add (add _v1_a _v2_b) _v5_previous) = (add _v1_a (add _v2_b _v5_previous))))
    => (@Eq.ndrec Nat (add (add _v1_a _v2_b) _v5_previous) (fun (_v7_replacement : Nat) => ((Nat.succ (add (add _v1_a _v2_b)
    _v5_previous)) = (Nat.succ _v7_replacement))) rfl (add _v1_a (add _v2_b _v5_previous)) _v6_induction))) _v3_c)

def equivFrom (_v1_A : Type) (_v2_B : Type) (_v3_equivalence : (Equiv _v1_A _v2_B)) (_v4_value : _v2_B) : _v1_A :=
  ((PSigma.fst (PSigma.snd _v3_equivalence)) _v4_value)

def equivTo (_v1_A : Type) (_v2_B : Type) (_v3_equivalence : (Equiv _v1_A _v2_B)) (_v4_value : _v1_A) : _v2_B :=
  ((PSigma.fst _v3_equivalence) _v4_value)

abbrev NatLT (_v1_left : Nat) (_v2_right : Nat) : Prop :=
  (NatLE (Nat.succ _v1_left) _v2_right)

theorem add_right_swap (_v1_a : Nat) (_v2_b : Nat) (_v3_c : Nat) : ((add (add _v1_a _v2_b) _v3_c) = (add (add _v1_a _v3_c) _v2_b)) :=
  (@Eq.ndrec Nat (add _v1_a (add _v3_c _v2_b)) (fun (_v4_replacement : Nat) => (@Eq Nat (add (add _v1_a _v2_b) _v3_c)
    _v4_replacement)) (@Eq.ndrec Nat (add _v1_a (add _v2_b _v3_c)) (fun (_v5_replacement : Nat) => (@Eq Nat (add (add _v1_a _v2_b)
    _v3_c) _v5_replacement)) (add_assoc _v1_a _v2_b _v3_c) (add _v1_a (add _v3_c _v2_b)) (@Eq.ndrec Nat (add _v2_b _v3_c) (fun
    (_v6_replacement : Nat) => (@Eq Nat (add _v1_a (add _v2_b _v3_c)) (add _v1_a _v6_replacement))) rfl (add _v3_c _v2_b)
    (add_comm _v2_b _v3_c))) (add (add _v1_a _v3_c) _v2_b) (@Eq.ndrec Nat (add (add _v1_a _v3_c) _v2_b) (fun (_v7_replacement :
    Nat) => (@Eq Nat _v7_replacement (add (add _v1_a _v3_c) _v2_b))) rfl (add _v1_a (add _v3_c _v2_b)) (add_assoc _v1_a _v3_c
    _v2_b)))

theorem succ_mul (_v1_m : Nat) (_v2_n : Nat) : ((mul (Nat.succ _v1_m) _v2_n) = (add (mul _v1_m _v2_n) _v2_n)) :=
  (@dttRec_Nat (fun (_v3_value : Nat) => ((mul (Nat.succ _v1_m) _v3_value) = (add (mul _v1_m _v3_value) _v3_value))) rfl (fun
    (_v4_previous : Nat) => (fun (_v5_induction : ((mul (Nat.succ _v1_m) _v4_previous) = (add (mul _v1_m _v4_previous)
    _v4_previous))) => (@Eq.ndrec Nat (Nat.succ (add (add (mul _v1_m _v4_previous) _v4_previous) _v1_m)) (fun (_v6_replacement :
    Nat) => (@Eq Nat (Nat.succ (add (mul (Nat.succ _v1_m) _v4_previous) _v1_m)) _v6_replacement)) (@Eq.ndrec Nat (mul (Nat.succ
    _v1_m) _v4_previous) (fun (_v7_replacement : Nat) => (@Eq Nat (Nat.succ (add (mul (Nat.succ _v1_m) _v4_previous) _v1_m))
    (Nat.succ (add _v7_replacement _v1_m)))) rfl (add (mul _v1_m _v4_previous) _v4_previous) _v5_induction) (Nat.succ (add (add
    (mul _v1_m _v4_previous) _v1_m) _v4_previous)) (@Eq.ndrec Nat (add (add (mul _v1_m _v4_previous) _v4_previous) _v1_m) (fun
    (_v8_replacement : Nat) => (@Eq Nat (Nat.succ (add (add (mul _v1_m _v4_previous) _v4_previous) _v1_m)) (Nat.succ
    _v8_replacement))) rfl (add (add (mul _v1_m _v4_previous) _v1_m) _v4_previous) (add_right_swap (mul _v1_m _v4_previous)
    _v4_previous _v1_m))))) _v2_n)

theorem zero_mul (_v1_n : Nat) : ((mul Nat.zero _v1_n) = Nat.zero) :=
  (@dttRec_Nat (fun (_v2_value : Nat) => ((mul Nat.zero _v2_value) = Nat.zero)) rfl (fun (_v3_previous : Nat) => (fun
    (_v4_induction : ((mul Nat.zero _v3_previous) = Nat.zero)) => _v4_induction)) _v1_n)

theorem mul_comm (_v1_a : Nat) (_v2_b : Nat) : ((mul _v1_a _v2_b) = (mul _v2_b _v1_a)) :=
  (@dttRec_Nat (fun (_v3_value : Nat) => ((mul _v1_a _v3_value) = (mul _v3_value _v1_a))) (@Eq.ndrec Nat (mul Nat.zero _v1_a) (fun
    (_v4_replacement : Nat) => (@Eq Nat _v4_replacement (mul Nat.zero _v1_a))) rfl Nat.zero (zero_mul _v1_a)) (fun (_v5_previous :
    Nat) => (fun (_v6_induction : ((mul _v1_a _v5_previous) = (mul _v5_previous _v1_a))) => (@Eq.ndrec Nat (add (mul _v5_previous
    _v1_a) _v1_a) (fun (_v7_replacement : Nat) => (@Eq Nat (add (mul _v1_a _v5_previous) _v1_a) _v7_replacement)) (@Eq.ndrec Nat
    (mul _v1_a _v5_previous) (fun (_v8_replacement : Nat) => (@Eq Nat (add (mul _v1_a _v5_previous) _v1_a) (add _v8_replacement
    _v1_a))) rfl (mul _v5_previous _v1_a) _v6_induction) (mul (Nat.succ _v5_previous) _v1_a) (@Eq.ndrec Nat (mul (Nat.succ
    _v5_previous) _v1_a) (fun (_v9_replacement : Nat) => (@Eq Nat _v9_replacement (mul (Nat.succ _v5_previous) _v1_a))) rfl (add
    (mul _v5_previous _v1_a) _v1_a) (succ_mul _v5_previous _v1_a))))) _v2_b)

theorem natAddLeftMono (_v1_left : Nat) (_v2_right : Nat) (_v3_shared : Nat) (_v4_ordered : (NatLE _v1_left _v2_right)) : (NatLE
    (add _v1_left _v3_shared) (add _v2_right _v3_shared)) :=
  (@dttRec_Nat (fun (_v5_value : Nat) => (NatLE (add _v1_left _v5_value) (add _v2_right _v5_value))) _v4_ordered (fun
    (_v6_previous : Nat) => (fun (_v7_induction : (NatLE (add _v1_left _v6_previous) (add _v2_right _v6_previous))) =>
    (NatLE.succLE (add _v1_left _v6_previous) (add _v2_right _v6_previous) _v7_induction))) _v3_shared)

theorem natLE_succ_inv (_v1_a : Nat) (_v2_b : Nat) (_v3_evidence : (NatLE (Nat.succ _v1_a) (Nat.succ _v2_b))) : (NatLE _v1_a _v2_b) :=
  (@NatLE.rec (fun (_v4_lower : Nat) (_v5_upper : Nat) (_v6_evidence : (NatLE _v4_lower _v5_upper)) => (NatLE (pred _v4_lower)
    (pred _v5_upper))) (fun (_v7_bound : Nat) => (NatLE.zeroLE (pred _v7_bound))) (fun (_v8_lowerPrevious : Nat) => (fun
    (_v9_upperPrevious : Nat) => (fun (_v10_previousEvidence : (NatLE _v8_lowerPrevious _v9_upperPrevious)) => (fun
    (_v11_induction : (NatLE (pred _v8_lowerPrevious) (pred _v9_upperPrevious))) => _v10_previousEvidence)))) (Nat.succ _v1_a)
    (Nat.succ _v2_b) _v3_evidence)

theorem natLE_zero_eq (_v1_n : Nat) (_v2_evidence : (NatLE _v1_n Nat.zero)) : (_v1_n = Nat.zero) :=
  ((@NatLE.rec (fun (_v3_lower : Nat) (_v4_upper : Nat) (_v5_evidence : (NatLE _v3_lower _v4_upper)) => ((∀ (_v6_upperIsZero :
    (_v4_upper = Nat.zero)), (_v3_lower = Nat.zero)) : Prop)) (fun (_v7_bound : Nat) => (fun (_v8_upperIsZero : (_v7_bound =
    Nat.zero)) => rfl)) (fun (_v9_lowerPrevious : Nat) => (fun (_v10_upperPrevious : Nat) => (fun (_v11_previousEvidence : (NatLE
    _v9_lowerPrevious _v10_upperPrevious)) => (fun (_v13_induction : ((∀ (_v12_upperIsZero : (_v10_upperPrevious = Nat.zero)),
    (_v9_lowerPrevious = Nat.zero)) : Prop)) => (fun (_v14_upperIsZero : ((Nat.succ _v10_upperPrevious) = Nat.zero)) =>
    (@False.elim ((Nat.succ _v9_lowerPrevious) = Nat.zero) (natSucc_ne_zero _v10_upperPrevious _v14_upperIsZero))))))) _v1_n
    Nat.zero _v2_evidence) rfl)

theorem natLE_trans (_v1_a : Nat) (_v2_b : Nat) (_v3_c : Nat) (_v4_first : (NatLE _v1_a _v2_b)) (_v5_second : (NatLE _v2_b _v3_c)) : (NatLE _v1_a _v3_c) :=
  ((@NatLE.rec (fun (_v6_lower : Nat) (_v7_upper : Nat) (_v8_evidence : (NatLE _v6_lower _v7_upper)) => ((∀ (_v9_upperBound :
    Nat), ((∀ (_v10_secondEvidence : (NatLE _v7_upper _v9_upperBound)), (NatLE _v6_lower _v9_upperBound)) : Prop)) : Prop)) (fun
    (_v11_bound : Nat) => (fun (_v12_upperBound : Nat) => (fun (_v13_secondEvidence : (NatLE _v11_bound _v12_upperBound)) =>
    (NatLE.zeroLE _v12_upperBound)))) (fun (_v14_lowerPrevious : Nat) => (fun (_v15_upperPrevious : Nat) => (fun
    (_v16_previousEvidence : (NatLE _v14_lowerPrevious _v15_upperPrevious)) => (fun (_v19_induction : ((∀ (_v17_upperBound : Nat),
    ((∀ (_v18_secondEvidence : (NatLE _v15_upperPrevious _v17_upperBound)), (NatLE _v14_lowerPrevious _v17_upperBound)) : Prop)) :
    Prop)) => (fun (_v20_upperBound : Nat) => (@dttRec_Nat (fun (_v21_value : Nat) => ((∀ (_v22_secondEvidence : (NatLE (Nat.succ
    _v15_upperPrevious) _v21_value)), (NatLE (Nat.succ _v14_lowerPrevious) _v21_value)) : Prop)) (fun (_v23_secondEvidence :
    (NatLE (Nat.succ _v15_upperPrevious) Nat.zero)) => (@False.elim (NatLE (Nat.succ _v14_lowerPrevious) Nat.zero)
    (natSucc_ne_zero _v15_upperPrevious (natLE_zero_eq (Nat.succ _v15_upperPrevious) _v23_secondEvidence)))) (fun (_v24_previous :
    Nat) => (fun (_v26_induction : ((∀ (_v25_secondEvidence : (NatLE (Nat.succ _v15_upperPrevious) _v24_previous)), (NatLE
    (Nat.succ _v14_lowerPrevious) _v24_previous)) : Prop)) => (fun (_v27_secondEvidence : (NatLE (Nat.succ _v15_upperPrevious)
    (Nat.succ _v24_previous))) => (NatLE.succLE _v14_lowerPrevious _v24_previous (_v19_induction _v24_previous (natLE_succ_inv
    _v15_upperPrevious _v24_previous _v27_secondEvidence)))))) _v20_upperBound)))))) _v1_a _v2_b _v4_first) _v3_c _v5_second)

theorem natAddMono (_v1_first : Nat) (_v2_firstUpper : Nat) (_v3_second : Nat) (_v4_secondUpper : Nat) (_v5_firstOrdered : (NatLE
    _v1_first _v2_firstUpper)) (_v6_secondOrdered : (NatLE _v3_second _v4_secondUpper)) : (NatLE (add _v1_first _v3_second) (add
    _v2_firstUpper _v4_secondUpper)) :=
  (natLE_trans (add _v1_first _v3_second) (add _v2_firstUpper _v3_second) (add _v2_firstUpper _v4_secondUpper) (natAddLeftMono
    _v1_first _v2_firstUpper _v3_second _v5_firstOrdered) (@Eq.ndrec Nat (add _v4_secondUpper _v2_firstUpper) (fun (_v7_endpoint :
    Nat) => (NatLE (add _v2_firstUpper _v3_second) _v7_endpoint)) (@Eq.ndrec Nat (add _v3_second _v2_firstUpper) (fun
    (_v8_endpoint : Nat) => (NatLE _v8_endpoint (add _v4_secondUpper _v2_firstUpper))) (natAddLeftMono _v3_second _v4_secondUpper
    _v2_firstUpper _v6_secondOrdered) (add _v2_firstUpper _v3_second) (add_comm _v3_second _v2_firstUpper)) (add _v2_firstUpper
    _v4_secondUpper) (add_comm _v4_secondUpper _v2_firstUpper)))

theorem natLE_refl (_v1_n : Nat) : (NatLE _v1_n _v1_n) :=
  (@dttRec_Nat (fun (_v2_value : Nat) => (NatLE _v2_value _v2_value)) (NatLE.zeroLE Nat.zero) (fun (_v3_previous : Nat) => (fun
    (_v4_induction : (NatLE _v3_previous _v3_previous)) => (NatLE.succLE _v3_previous _v3_previous _v4_induction))) _v1_n)

theorem natMulLeftMono (_v1_left : Nat) (_v2_right : Nat) (_v3_shared : Nat) (_v4_ordered : (NatLE _v1_left _v2_right)) : (NatLE
    (mul _v1_left _v3_shared) (mul _v2_right _v3_shared)) :=
  (@dttRec_Nat (fun (_v5_value : Nat) => (NatLE (mul _v1_left _v5_value) (mul _v2_right _v5_value))) (natLE_refl Nat.zero) (fun
    (_v6_previous : Nat) => (fun (_v7_induction : (NatLE (mul _v1_left _v6_previous) (mul _v2_right _v6_previous))) => (natAddMono
    (mul _v1_left _v6_previous) (mul _v2_right _v6_previous) _v1_left _v2_right _v7_induction _v4_ordered))) _v3_shared)

theorem natMulMono (_v1_first : Nat) (_v2_firstUpper : Nat) (_v3_second : Nat) (_v4_secondUpper : Nat) (_v5_firstOrdered : (NatLE
    _v1_first _v2_firstUpper)) (_v6_secondOrdered : (NatLE _v3_second _v4_secondUpper)) : (NatLE (mul _v1_first _v3_second) (mul
    _v2_firstUpper _v4_secondUpper)) :=
  (natLE_trans (mul _v1_first _v3_second) (mul _v2_firstUpper _v3_second) (mul _v2_firstUpper _v4_secondUpper) (natMulLeftMono
    _v1_first _v2_firstUpper _v3_second _v5_firstOrdered) (@Eq.ndrec Nat (mul _v4_secondUpper _v2_firstUpper) (fun (_v7_endpoint :
    Nat) => (NatLE (mul _v2_firstUpper _v3_second) _v7_endpoint)) (@Eq.ndrec Nat (mul _v3_second _v2_firstUpper) (fun
    (_v8_endpoint : Nat) => (NatLE _v8_endpoint (mul _v4_secondUpper _v2_firstUpper))) (natMulLeftMono _v3_second _v4_secondUpper
    _v2_firstUpper _v6_secondOrdered) (mul _v2_firstUpper _v3_second) (mul_comm _v3_second _v2_firstUpper)) (mul _v2_firstUpper
    _v4_secondUpper) (mul_comm _v4_secondUpper _v2_firstUpper)))

def comparePowerWindowSuccessor (_v1_beforeLeft : Nat) (_v2_right : Nat) (_v4_compareEarlier : (∀ (_v3_beforeRight : Nat),
    (xmlCoproduct% ((NatLE _v1_beforeLeft _v3_beforeRight)) ((NatLT _v3_beforeRight _v1_beforeLeft))))) : (xmlCoproduct% ((NatLE
    (Nat.succ _v1_beforeLeft) _v2_right)) ((NatLT _v2_right (Nat.succ _v1_beforeLeft)))) :=
  (show (xmlCoproduct% ((NatLE (Nat.succ _v1_beforeLeft) _v2_right)) ((NatLT _v2_right (Nat.succ _v1_beforeLeft)))) from (match _v2_right with
| (Nat.zero) => (xmlSumInr% ((NatLE (Nat.succ _v1_beforeLeft) Nat.zero)) ((NatLT Nat.zero (Nat.succ _v1_beforeLeft)))
    ((NatLE.succLE Nat.zero _v1_beforeLeft (NatLE.zeroLE _v1_beforeLeft))))
| (Nat.succ _v5_beforeRight) => (xmlSumElim% ((fun (_v6_ordered : (NatLE _v1_beforeLeft _v5_beforeRight)) => (xmlSumInl% ((NatLE
    (Nat.succ _v1_beforeLeft) (Nat.succ _v5_beforeRight))) ((NatLT (Nat.succ _v5_beforeRight) (Nat.succ _v1_beforeLeft)))
    ((NatLE.succLE _v1_beforeLeft _v5_beforeRight _v6_ordered))))) ((fun (_v7_strict : (NatLT _v5_beforeRight _v1_beforeLeft)) =>
    (xmlSumInr% ((NatLE (Nat.succ _v1_beforeLeft) (Nat.succ _v5_beforeRight))) ((NatLT (Nat.succ _v5_beforeRight) (Nat.succ
    _v1_beforeLeft))) ((NatLE.succLE (Nat.succ _v5_beforeRight) _v1_beforeLeft _v7_strict))))) ((_v4_compareEarlier
    _v5_beforeRight)))))

def powerWindowCompare (_v1_left : Nat) (_v2_right : Nat) : (xmlCoproduct% ((NatLE _v1_left _v2_right)) ((NatLT _v2_right _v1_left))) :=
  (show (xmlCoproduct% ((NatLE _v1_left _v2_right)) ((NatLT _v2_right _v1_left))) from (match _v1_left with
| (Nat.zero) => (xmlSumInl% ((NatLE Nat.zero _v2_right)) ((NatLT _v2_right Nat.zero)) ((NatLE.zeroLE _v2_right)))
| (Nat.succ _v3_beforeLeft) => (comparePowerWindowSuccessor _v3_beforeLeft _v2_right (fun (_v4_beforeRight : Nat) => (powerWindowCompare _v3_beforeLeft _v4_beforeRight)))))
termination_by structural _v1_left

def enclosingPowerSearchData (_v1_base : Nat) (_v2_size : Nat) (_v3_fuel : Nat) : (∀ (_v4_exponent : Nat), (∀ (_v5_power : Nat),
    (∀ (_v6_powerEquation : (_v5_power = (pow _v1_base _v4_exponent))), (∀ (_v7_upper : (NatLE _v5_power (mul _v1_base
    _v2_size))), (∀ (_v8_covered : (NatLE _v2_size (pow _v1_base (add _v3_fuel _v4_exponent)))), (PSigma (fun (_v9_exponent : Nat)
    => (And (NatLE _v2_size (pow _v1_base _v9_exponent)) (NatLE (pow _v1_base _v9_exponent) (mul _v1_base _v2_size)))))))))) :=
  (show (∀ (_v10_exponent : Nat), (∀ (_v11_power : Nat), (∀ (_v12_powerEquation : (_v11_power = (pow _v1_base _v10_exponent))), (∀
    (_v13_upper : (NatLE _v11_power (mul _v1_base _v2_size))), (∀ (_v14_covered : (NatLE _v2_size (pow _v1_base (add _v3_fuel
    _v10_exponent)))), (PSigma (fun (_v15_exponent : Nat) => (And (NatLE _v2_size (pow _v1_base _v15_exponent)) (NatLE (pow
    _v1_base _v15_exponent) (mul _v1_base _v2_size)))))))))) from (match _v3_fuel with
| (Nat.zero) => (fun (_v16_exponent : Nat) => (fun (_v17_power : Nat) => (fun (_v18_powerEquation : (_v17_power = (pow _v1_base
    _v16_exponent))) => (fun (_v19_upper : (NatLE _v17_power (mul _v1_base _v2_size))) => (fun (_v20_covered : (NatLE _v2_size
    (pow _v1_base (add Nat.zero _v16_exponent)))) => (PSigma.mk _v16_exponent (And.intro (@Eq.ndrec Nat (add Nat.zero
    _v16_exponent) (fun (_v21_lastExponent : Nat) => (NatLE _v2_size (pow _v1_base _v21_lastExponent))) _v20_covered _v16_exponent
    (zero_add _v16_exponent)) (@Eq.ndrec Nat _v17_power (fun (_v22_lastPower : Nat) => (NatLE _v22_lastPower (mul _v1_base
    _v2_size))) _v19_upper (pow _v1_base _v16_exponent) _v18_powerEquation))))))))
| (Nat.succ _v23_previous) => (fun (_v24_exponent : Nat) => (fun (_v25_power : Nat) => (fun (_v26_powerEquation : (_v25_power =
    (pow _v1_base _v24_exponent))) => (fun (_v27_upper : (NatLE _v25_power (mul _v1_base _v2_size))) => (fun (_v28_covered :
    (NatLE _v2_size (pow _v1_base (add (Nat.succ _v23_previous) _v24_exponent)))) => (xmlSumElim% ((fun (_v29_atMost : (NatLE
    _v2_size _v25_power)) => (PSigma.mk _v24_exponent (And.intro (@Eq.ndrec Nat _v25_power (fun (_v30_powerValue : Nat) => (NatLE
    _v2_size _v30_powerValue)) _v29_atMost (pow _v1_base _v24_exponent) _v26_powerEquation) (@Eq.ndrec Nat _v25_power (fun
    (_v31_powerValue : Nat) => (NatLE _v31_powerValue (mul _v1_base _v2_size))) _v27_upper (pow _v1_base _v24_exponent)
    _v26_powerEquation))))) ((fun (_v32_larger : (NatLT _v25_power _v2_size)) => ((enclosingPowerSearchData _v1_base _v2_size
    _v23_previous) (Nat.succ _v24_exponent) (mul _v25_power _v1_base) (@Eq.ndrec Nat _v25_power (fun (_v33_oldPower : Nat) =>
    ((mul _v25_power _v1_base) = (mul _v33_oldPower _v1_base))) rfl (pow _v1_base _v24_exponent) _v26_powerEquation) (@Eq.ndrec
    Nat (mul _v2_size _v1_base) (fun (_v34_enclosingBound : Nat) => (NatLE (mul _v25_power _v1_base) _v34_enclosingBound))
    (natMulMono _v25_power _v2_size _v1_base _v1_base (natLE_trans _v25_power (Nat.succ _v25_power) _v2_size (natAddMono
    _v25_power _v25_power Nat.zero (Nat.succ Nat.zero) (natLE_refl _v25_power) (NatLE.zeroLE (Nat.succ Nat.zero))) _v32_larger)
    (natLE_refl _v1_base)) (mul _v1_base _v2_size) (mul_comm _v2_size _v1_base)) (@Eq.ndrec Nat (add (Nat.succ _v23_previous)
    _v24_exponent) (fun (_v35_lastExponent : Nat) => (NatLE _v2_size (pow _v1_base _v35_lastExponent))) _v28_covered (add
    _v23_previous (Nat.succ _v24_exponent)) (succ_add _v23_previous _v24_exponent))))) ((powerWindowCompare _v2_size
    _v25_power))))))))))
termination_by structural _v3_fuel

theorem natPow_positive (_v1_base : Nat) (_v2_exponent : Nat) (_v3_positive : (NatLE (Nat.succ Nat.zero) _v1_base)) : (NatLE (Nat.succ Nat.zero) (pow _v1_base _v2_exponent)) :=
  (@dttRec_Nat (fun (_v4_value : Nat) => (NatLE (Nat.succ Nat.zero) (pow _v1_base _v4_value))) (natLE_refl (Nat.succ Nat.zero))
    (fun (_v5_previous : Nat) => (fun (_v6_induction : (NatLE (Nat.succ Nat.zero) (pow _v1_base _v5_previous))) => (natMulMono
    (Nat.succ Nat.zero) (pow _v1_base _v5_previous) (Nat.succ Nat.zero) _v1_base _v6_induction _v3_positive))) _v2_exponent)

theorem mul_two (_v1_n : Nat) : ((mul _v1_n (Nat.succ (Nat.succ Nat.zero))) = (add _v1_n _v1_n)) :=
  (@Eq.ndrec Nat (add Nat.zero _v1_n) (fun (_v2_replacement : Nat) => ((add (add Nat.zero _v1_n) _v1_n) = (add _v2_replacement _v1_n))) rfl _v1_n (zero_add _v1_n))

theorem powerWindowSuccLeProduct (_v1_value : Nat) (_v2_base : Nat) (_v3_positive : (NatLE (Nat.succ Nat.zero) _v1_value))
    (_v4_baseAtLeastTwo : (NatLE (Nat.succ (Nat.succ Nat.zero)) _v2_base)) : (NatLE (Nat.succ _v1_value) (mul _v1_value _v2_base))
    :=
  (natLE_trans (Nat.succ _v1_value) (mul _v1_value (Nat.succ (Nat.succ Nat.zero))) (mul _v1_value _v2_base) (@Eq.ndrec Nat (add
    _v1_value _v1_value) (fun (_v5_double : Nat) => (NatLE (Nat.succ _v1_value) _v5_double)) (natAddMono _v1_value _v1_value
    (Nat.succ Nat.zero) _v1_value (natLE_refl _v1_value) _v3_positive) (mul _v1_value (Nat.succ (Nat.succ Nat.zero))) (@Eq.ndrec
    Nat (mul _v1_value (Nat.succ (Nat.succ Nat.zero))) (fun (_v6_endpoint : Nat) => (@Eq Nat _v6_endpoint (mul _v1_value (Nat.succ
    (Nat.succ Nat.zero))))) rfl (add _v1_value _v1_value) (mul_two _v1_value))) (natMulMono _v1_value _v1_value (Nat.succ
    (Nat.succ Nat.zero)) _v2_base (natLE_refl _v1_value) _v4_baseAtLeastTwo))

theorem powerWindowFuelCovers (_v1_base : Nat) (_v2_size : Nat) (_v3_baseAtLeastTwo : (NatLE (Nat.succ (Nat.succ Nat.zero)) _v1_base)) : (NatLE _v2_size (pow _v1_base _v2_size)) :=
  (@dttRec_Nat (fun (_v4_index : Nat) => (NatLE _v4_index (pow _v1_base _v4_index))) (NatLE.zeroLE (pow _v1_base Nat.zero)) (fun
    (_v5_previous : Nat) => (fun (_v6_induction : (NatLE _v5_previous (pow _v1_base _v5_previous))) => (natLE_trans (Nat.succ
    _v5_previous) (Nat.succ (pow _v1_base _v5_previous)) (pow _v1_base (Nat.succ _v5_previous)) (NatLE.succLE _v5_previous (pow
    _v1_base _v5_previous) _v6_induction) (powerWindowSuccLeProduct (pow _v1_base _v5_previous) _v1_base (natPow_positive _v1_base
    _v5_previous (natLE_trans (Nat.succ Nat.zero) (Nat.succ (Nat.succ Nat.zero)) _v1_base (NatLE.succLE Nat.zero (Nat.succ
    Nat.zero) (NatLE.zeroLE (Nat.succ Nat.zero))) _v3_baseAtLeastTwo)) _v3_baseAtLeastTwo)))) _v2_size)

def enclosingPowerWindowData (_v1_base : Nat) (_v2_size : Nat) (_v3_baseAtLeastTwo : (NatLE (Nat.succ (Nat.succ Nat.zero))
    _v1_base)) (_v4_sizePositive : (NatLE (Nat.succ Nat.zero) _v2_size)) : (PSigma (fun (_v5_exponent : Nat) => (And (NatLE
    _v2_size (pow _v1_base _v5_exponent)) (NatLE (pow _v1_base _v5_exponent) (mul _v1_base _v2_size))))) :=
  ((enclosingPowerSearchData _v1_base _v2_size _v2_size) Nat.zero (Nat.succ Nat.zero) rfl (natMulMono (Nat.succ Nat.zero) _v1_base
    (Nat.succ Nat.zero) _v2_size (natLE_trans (Nat.succ Nat.zero) (Nat.succ (Nat.succ Nat.zero)) _v1_base (NatLE.succLE Nat.zero
    (Nat.succ Nat.zero) (NatLE.zeroLE (Nat.succ Nat.zero))) _v3_baseAtLeastTwo) _v4_sizePositive) (powerWindowFuelCovers _v1_base
    _v2_size _v3_baseAtLeastTwo))

abbrev EqualityDecision (_v1_A : Type) (_v2_left : _v1_A) (_v3_right : _v1_A) : Type _ :=
  (xmlCoproduct% ((_v2_left = _v3_right)) ((((_v2_left = _v3_right) → False) : Prop)))

def natEqualityDecision (_v1_left : Nat) (_v2_right : Nat) : (EqualityDecision Nat _v1_left _v2_right) :=
  ((@dttRec_Nat (fun (_v3_bound : Nat) => (∀ (_v4_right : Nat), (EqualityDecision Nat _v3_bound _v4_right))) (fun (_v5_right :
    Nat) => (show (EqualityDecision Nat Nat.zero _v5_right) from (match _v5_right with
| (Nat.zero) => (xmlSumInl% ((Nat.zero = Nat.zero)) ((((Nat.zero = Nat.zero) → False) : Prop)) (rfl))
| (Nat.succ _v6_previous) => (xmlSumInr% ((Nat.zero = (Nat.succ _v6_previous))) ((((Nat.zero = (Nat.succ _v6_previous)) → False) :
    Prop)) ((fun (_v7_equality : (Nat.zero = (Nat.succ _v6_previous))) => (natSucc_ne_zero _v6_previous (@Eq.ndrec Nat Nat.zero
    (fun (_v8_replacement : Nat) => (@Eq Nat _v8_replacement Nat.zero)) rfl (Nat.succ _v6_previous) _v7_equality)))))))) (fun
    (_v9_previous : Nat) => (fun (_v11_induction : (∀ (_v10_right : Nat), (EqualityDecision Nat _v9_previous _v10_right))) => (fun
    (_v12_right : Nat) => (show (EqualityDecision Nat (Nat.succ _v9_previous) _v12_right) from (match _v12_right with
| (Nat.zero) => (xmlSumInr% (((Nat.succ _v9_previous) = Nat.zero)) (((((Nat.succ _v9_previous) = Nat.zero) → False) : Prop)) ((fun
    (_v13_equality : ((Nat.succ _v9_previous) = Nat.zero)) => (natSucc_ne_zero _v9_previous _v13_equality))))
| (Nat.succ _v14_previous) => (xmlSumElim% ((fun (_v15_leftValue : (_v9_previous = _v14_previous)) => (xmlSumInl% (((Nat.succ
    _v9_previous) = (Nat.succ _v14_previous))) (((((Nat.succ _v9_previous) = (Nat.succ _v14_previous)) → False) : Prop))
    ((@Eq.ndrec Nat _v9_previous (fun (_v16_replacement : Nat) => ((Nat.succ _v9_previous) = (Nat.succ _v16_replacement))) rfl
    _v14_previous _v15_leftValue))))) ((fun (_v17_rightValue : (((_v9_previous = _v14_previous) → False) : Prop)) => (xmlSumInr%
    (((Nat.succ _v9_previous) = (Nat.succ _v14_previous))) (((((Nat.succ _v9_previous) = (Nat.succ _v14_previous)) → False) :
    Prop)) ((fun (_v18_equality : ((Nat.succ _v9_previous) = (Nat.succ _v14_previous))) => (_v17_rightValue (natSucc_injective
    _v9_previous _v14_previous _v18_equality))))))) ((_v11_induction _v14_previous)))))))) _v1_left) _v2_right)

theorem one_mul (_v1_n : Nat) : ((mul (Nat.succ Nat.zero) _v1_n) = _v1_n) :=
  (@dttRec_Nat (fun (_v2_value : Nat) => ((mul (Nat.succ Nat.zero) _v2_value) = _v2_value)) rfl (fun (_v3_previous : Nat) => (fun
    (_v4_induction : ((mul (Nat.succ Nat.zero) _v3_previous) = _v3_previous)) => (@Eq.ndrec Nat (mul (Nat.succ Nat.zero)
    _v3_previous) (fun (_v5_replacement : Nat) => ((add (mul (Nat.succ Nat.zero) _v3_previous) (Nat.succ Nat.zero)) = (Nat.succ
    _v5_replacement))) rfl _v3_previous _v4_induction))) _v1_n)

theorem natLE_additiveGap (_v1_used : Nat) (_v2_budget : Nat) (_v3_withinBudget : (NatLE _v1_used _v2_budget)) : (Exists (fun
    (_v4_padding : Nat) => ((add _v1_used _v4_padding) = _v2_budget))) :=
  (@NatLE.rec (fun (_v5_motiveLower : Nat) (_v6_motiveUpper : Nat) (_v7_motiveBound : (NatLE _v5_motiveLower _v6_motiveUpper)) =>
    (Exists (fun (_v8_padding : Nat) => ((add _v5_motiveLower _v8_padding) = _v6_motiveUpper)))) (fun (_v9_remainingBudget : Nat)
    => (Exists.intro _v9_remainingBudget (zero_add _v9_remainingBudget))) (fun (_v10_previousCost : Nat) => (fun
    (_v11_previousBudget : Nat) => (fun (_v12_previousBound : (NatLE _v10_previousCost _v11_previousBudget)) => (fun
    (_v14_induction : (Exists (fun (_v13_padding : Nat) => ((add _v10_previousCost _v13_padding) = _v11_previousBudget)))) =>
    (Exists.elim _v14_induction (fun (_v15_addedOperations : Nat) => (fun (_v16_previousEquality : ((add _v10_previousCost
    _v15_addedOperations) = _v11_previousBudget)) => (Exists.intro _v15_addedOperations (@Eq.ndrec Nat (Nat.succ (add
    _v10_previousCost _v15_addedOperations)) (fun (_v17_substitute : Nat) => (@Eq Nat (add (Nat.succ _v10_previousCost)
    _v15_addedOperations) _v17_substitute)) (succ_add _v10_previousCost _v15_addedOperations) (Nat.succ _v11_previousBudget)
    (@Eq.ndrec Nat (add _v10_previousCost _v15_addedOperations) (fun (_v18_substitute : Nat) => (@Eq Nat (Nat.succ (add
    _v10_previousCost _v15_addedOperations)) (Nat.succ _v18_substitute))) rfl _v11_previousBudget _v16_previousEquality))))))))))
    _v1_used _v2_budget _v3_withinBudget)

theorem mul_add (_v1_a : Nat) (_v2_b : Nat) (_v3_c : Nat) : ((mul _v1_a (add _v2_b _v3_c)) = (add (mul _v1_a _v2_b) (mul _v1_a _v3_c))) :=
  (@dttRec_Nat (fun (_v4_value : Nat) => ((mul _v1_a (add _v2_b _v4_value)) = (add (mul _v1_a _v2_b) (mul _v1_a _v4_value)))) rfl
    (fun (_v5_previous : Nat) => (fun (_v6_induction : ((mul _v1_a (add _v2_b _v5_previous)) = (add (mul _v1_a _v2_b) (mul _v1_a
    _v5_previous)))) => (@Eq.ndrec Nat (add (add (mul _v1_a _v2_b) (mul _v1_a _v5_previous)) _v1_a) (fun (_v7_replacement : Nat)
    => (@Eq Nat (add (mul _v1_a (add _v2_b _v5_previous)) _v1_a) _v7_replacement)) (@Eq.ndrec Nat (mul _v1_a (add _v2_b
    _v5_previous)) (fun (_v8_replacement : Nat) => (@Eq Nat (add (mul _v1_a (add _v2_b _v5_previous)) _v1_a) (add _v8_replacement
    _v1_a))) rfl (add (mul _v1_a _v2_b) (mul _v1_a _v5_previous)) _v6_induction) (add (mul _v1_a _v2_b) (add (mul _v1_a
    _v5_previous) _v1_a)) (add_assoc (mul _v1_a _v2_b) (mul _v1_a _v5_previous) _v1_a)))) _v3_c)

theorem mul_assoc (_v1_a : Nat) (_v2_b : Nat) (_v3_c : Nat) : ((mul (mul _v1_a _v2_b) _v3_c) = (mul _v1_a (mul _v2_b _v3_c))) :=
  (@dttRec_Nat (fun (_v4_value : Nat) => ((mul (mul _v1_a _v2_b) _v4_value) = (mul _v1_a (mul _v2_b _v4_value)))) rfl (fun
    (_v5_previous : Nat) => (fun (_v6_induction : ((mul (mul _v1_a _v2_b) _v5_previous) = (mul _v1_a (mul _v2_b _v5_previous))))
    => (@Eq.ndrec Nat (add (mul _v1_a (mul _v2_b _v5_previous)) (mul _v1_a _v2_b)) (fun (_v7_replacement : Nat) => (@Eq Nat (add
    (mul (mul _v1_a _v2_b) _v5_previous) (mul _v1_a _v2_b)) _v7_replacement)) (@Eq.ndrec Nat (mul (mul _v1_a _v2_b) _v5_previous)
    (fun (_v8_replacement : Nat) => (@Eq Nat (add (mul (mul _v1_a _v2_b) _v5_previous) (mul _v1_a _v2_b)) (add _v8_replacement
    (mul _v1_a _v2_b)))) rfl (mul _v1_a (mul _v2_b _v5_previous)) _v6_induction) (mul _v1_a (add (mul _v2_b _v5_previous) _v2_b))
    (@Eq.ndrec Nat (mul _v1_a (add (mul _v2_b _v5_previous) _v2_b)) (fun (_v9_replacement : Nat) => (@Eq Nat _v9_replacement (mul
    _v1_a (add (mul _v2_b _v5_previous) _v2_b)))) rfl (add (mul _v1_a (mul _v2_b _v5_previous)) (mul _v1_a _v2_b)) (mul_add _v1_a
    (mul _v2_b _v5_previous) _v2_b))))) _v3_c)

theorem pow_succ (_v1_base : Nat) (_v2_exponent : Nat) : ((pow _v1_base (Nat.succ _v2_exponent)) = (mul (pow _v1_base _v2_exponent) _v1_base)) :=
  rfl

theorem add_succ (_v1_m : Nat) (_v2_n : Nat) : ((add _v1_m (Nat.succ _v2_n)) = (Nat.succ (add _v1_m _v2_n))) :=
  rfl

theorem nat_strict_self_order_impossible (_v1_value : Nat) (_v2_strictSelfOrder : (NatLE (Nat.succ _v1_value) _v1_value)) : False :=
  ((@dttRec_Nat (fun (_v3_count : Nat) => ((∀ (_v4_strictSelfOrder : (NatLE (Nat.succ _v3_count) _v3_count)), False) : Prop)) (fun
    (_v5_strictSelfOrder : (NatLE (Nat.succ Nat.zero) Nat.zero)) => ((natSucc_ne_zero Nat.zero) (natLE_zero_eq (Nat.succ Nat.zero)
    _v5_strictSelfOrder))) (fun (_v6_count : Nat) => (fun (_v8_induction : ((∀ (_v7_strictSelfOrder : (NatLE (Nat.succ _v6_count)
    _v6_count)), False) : Prop)) => (fun (_v9_strictSelfOrder : (NatLE (Nat.succ (Nat.succ _v6_count)) (Nat.succ _v6_count))) =>
    (_v8_induction (natLE_succ_inv (Nat.succ _v6_count) _v6_count _v9_strictSelfOrder))))) _v1_value) _v2_strictSelfOrder)

abbrev Enumeration (_v1_A : Type) : Type _ :=
  (PSigma (fun (_v2_size : Nat) => (Equiv (Fin _v2_size) _v1_A)))

def enumFin (_v1_bound : Nat) : (Enumeration (Fin _v1_bound)) :=
  (PSigma.mk _v1_bound (PSigma.mk (fun (_v2_index : (Fin _v1_bound)) => _v2_index) (PSigma.mk (fun (_v3_value : (Fin _v1_bound))
    => _v3_value) (And.intro (fun (_v4_index : (Fin _v1_bound)) => rfl) (fun (_v5_value : (Fin _v1_bound)) => rfl)))))

def enumSize (_v1_A : Type) (_v2_enumeration : (Enumeration _v1_A)) : Nat :=
  (PSigma.fst _v2_enumeration)

def enumAt (_v1_A : Type) (_v2_enumeration : (Enumeration _v1_A)) (_v3_index : (Fin (enumSize _v1_A _v2_enumeration))) : _v1_A :=
  ((PSigma.fst (PSigma.snd _v2_enumeration)) _v3_index)

def equivProduct (_v1_A : Type) (_v2_B : Type) (_v3_C : Type) (_v4_D : Type) (_v5_left : (Equiv _v1_A _v3_C)) (_v6_right : (Equiv
    _v2_B _v4_D)) : (Equiv (PSigma (fun (_v7_first : _v1_A) => _v2_B)) (PSigma (fun (_v8_first : _v3_C) => _v4_D))) :=
  (PSigma.mk (fun (_v10_value : (PSigma (fun (_v9_first : _v1_A) => _v2_B))) => (PSigma.mk ((PSigma.fst _v5_left) (PSigma.fst
    _v10_value)) ((PSigma.fst _v6_right) (PSigma.snd _v10_value)))) (PSigma.mk (fun (_v12_value : (PSigma (fun (_v11_first :
    _v3_C) => _v4_D))) => (PSigma.mk ((PSigma.fst (PSigma.snd _v5_left)) (PSigma.fst _v12_value)) ((PSigma.fst (PSigma.snd
    _v6_right)) (PSigma.snd _v12_value)))) (And.intro (fun (_v14_value : (PSigma (fun (_v13_first : _v1_A) => _v2_B))) =>
    (@Eq.ndrec (PSigma (fun (_v15_first : _v1_A) => _v2_B)) ((fun (_v17_componentPair : (PSigma (fun (_v16_component : _v1_A) =>
    _v2_B))) => _v17_componentPair) (PSigma.mk (PSigma.fst _v14_value) ((PSigma.fst (PSigma.snd _v6_right)) ((PSigma.fst
    _v6_right) (PSigma.snd _v14_value))))) (fun (_v19_replacement : (PSigma (fun (_v18_first : _v1_A) => _v2_B))) => (@Eq (PSigma
    (fun (_v15_first : _v1_A) => _v2_B)) ((fun (_v21_componentPair : (PSigma (fun (_v20_component : _v1_A) => _v2_B))) =>
    _v21_componentPair) (PSigma.mk ((PSigma.fst (PSigma.snd _v5_left)) ((PSigma.fst _v5_left) (PSigma.fst _v14_value)))
    ((PSigma.fst (PSigma.snd _v6_right)) ((PSigma.fst _v6_right) (PSigma.snd _v14_value))))) _v19_replacement)) (@Eq.ndrec _v1_A
    ((PSigma.fst (PSigma.snd _v5_left)) ((PSigma.fst _v5_left) (PSigma.fst _v14_value))) (fun (_v22_replacement : _v1_A) => (@Eq
    (PSigma (fun (_v15_first : _v1_A) => _v2_B)) ((fun (_v24_componentPair : (PSigma (fun (_v23_component : _v1_A) => _v2_B))) =>
    _v24_componentPair) (PSigma.mk ((PSigma.fst (PSigma.snd _v5_left)) ((PSigma.fst _v5_left) (PSigma.fst _v14_value)))
    ((PSigma.fst (PSigma.snd _v6_right)) ((PSigma.fst _v6_right) (PSigma.snd _v14_value))))) ((fun (_v26_componentPair : (PSigma
    (fun (_v25_component : _v1_A) => _v2_B))) => _v26_componentPair) (PSigma.mk _v22_replacement ((PSigma.fst (PSigma.snd
    _v6_right)) ((PSigma.fst _v6_right) (PSigma.snd _v14_value))))))) rfl (PSigma.fst _v14_value) ((And.left (PSigma.snd
    (PSigma.snd _v5_left))) (PSigma.fst _v14_value))) _v14_value (@Eq.ndrec _v2_B ((PSigma.fst (PSigma.snd _v6_right))
    ((PSigma.fst _v6_right) (PSigma.snd _v14_value))) (fun (_v27_replacement : _v2_B) => (@Eq (PSigma (fun (_v15_first : _v1_A) =>
    _v2_B)) ((fun (_v29_componentPair : (PSigma (fun (_v28_component : _v1_A) => _v2_B))) => _v29_componentPair) (PSigma.mk
    (PSigma.fst _v14_value) ((PSigma.fst (PSigma.snd _v6_right)) ((PSigma.fst _v6_right) (PSigma.snd _v14_value))))) ((fun
    (_v31_componentPair : (PSigma (fun (_v30_component : _v1_A) => _v2_B))) => _v31_componentPair) (PSigma.mk (PSigma.fst
    _v14_value) _v27_replacement)))) rfl (PSigma.snd _v14_value) ((And.left (PSigma.snd (PSigma.snd _v6_right))) (PSigma.snd
    _v14_value))))) (fun (_v33_value : (PSigma (fun (_v32_first : _v3_C) => _v4_D))) => (@Eq.ndrec (PSigma (fun (_v34_first :
    _v3_C) => _v4_D)) ((fun (_v36_componentPair : (PSigma (fun (_v35_component : _v3_C) => _v4_D))) => _v36_componentPair)
    (PSigma.mk (PSigma.fst _v33_value) ((PSigma.fst _v6_right) ((PSigma.fst (PSigma.snd _v6_right)) (PSigma.snd _v33_value)))))
    (fun (_v38_replacement : (PSigma (fun (_v37_first : _v3_C) => _v4_D))) => (@Eq (PSigma (fun (_v34_first : _v3_C) => _v4_D))
    ((fun (_v40_componentPair : (PSigma (fun (_v39_component : _v3_C) => _v4_D))) => _v40_componentPair) (PSigma.mk ((PSigma.fst
    _v5_left) ((PSigma.fst (PSigma.snd _v5_left)) (PSigma.fst _v33_value))) ((PSigma.fst _v6_right) ((PSigma.fst (PSigma.snd
    _v6_right)) (PSigma.snd _v33_value))))) _v38_replacement)) (@Eq.ndrec _v3_C ((PSigma.fst _v5_left) ((PSigma.fst (PSigma.snd
    _v5_left)) (PSigma.fst _v33_value))) (fun (_v41_replacement : _v3_C) => (@Eq (PSigma (fun (_v34_first : _v3_C) => _v4_D))
    ((fun (_v43_componentPair : (PSigma (fun (_v42_component : _v3_C) => _v4_D))) => _v43_componentPair) (PSigma.mk ((PSigma.fst
    _v5_left) ((PSigma.fst (PSigma.snd _v5_left)) (PSigma.fst _v33_value))) ((PSigma.fst _v6_right) ((PSigma.fst (PSigma.snd
    _v6_right)) (PSigma.snd _v33_value))))) ((fun (_v45_componentPair : (PSigma (fun (_v44_component : _v3_C) => _v4_D))) =>
    _v45_componentPair) (PSigma.mk _v41_replacement ((PSigma.fst _v6_right) ((PSigma.fst (PSigma.snd _v6_right)) (PSigma.snd
    _v33_value))))))) rfl (PSigma.fst _v33_value) ((And.right (PSigma.snd (PSigma.snd _v5_left))) (PSigma.fst _v33_value)))
    _v33_value (@Eq.ndrec _v4_D ((PSigma.fst _v6_right) ((PSigma.fst (PSigma.snd _v6_right)) (PSigma.snd _v33_value))) (fun
    (_v46_replacement : _v4_D) => (@Eq (PSigma (fun (_v34_first : _v3_C) => _v4_D)) ((fun (_v48_componentPair : (PSigma (fun
    (_v47_component : _v3_C) => _v4_D))) => _v48_componentPair) (PSigma.mk (PSigma.fst _v33_value) ((PSigma.fst _v6_right)
    ((PSigma.fst (PSigma.snd _v6_right)) (PSigma.snd _v33_value))))) ((fun (_v50_componentPair : (PSigma (fun (_v49_component :
    _v3_C) => _v4_D))) => _v50_componentPair) (PSigma.mk (PSigma.fst _v33_value) _v46_replacement)))) rfl (PSigma.snd _v33_value)
    ((And.right (PSigma.snd (PSigma.snd _v6_right))) (PSigma.snd _v33_value))))))))

def enumProduct (_v1_A : Type) (_v2_B : Type) (_v3_left : (Enumeration _v1_A)) (_v4_right : (Enumeration _v2_B)) : (Enumeration (PSigma (fun (_v5_first : _v1_A) => _v2_B))) :=
  (PSigma.mk (mul (PSigma.fst _v3_left) (PSigma.fst _v4_right)) (equivCompose (Fin (mul (PSigma.fst _v3_left) (PSigma.fst
    _v4_right))) (PSigma (fun (_v6_first : (Fin (PSigma.fst _v3_left))) => (Fin (PSigma.fst _v4_right)))) (PSigma (fun (_v7_first
    : _v1_A) => _v2_B)) (finProductEquiv (PSigma.fst _v3_left) (PSigma.fst _v4_right)) (equivProduct (Fin (PSigma.fst _v3_left))
    (Fin (PSigma.fst _v4_right)) _v1_A _v2_B (PSigma.snd _v3_left) (PSigma.snd _v4_right))))

universe u258_0
def dependentCons (_v1_length : Nat) (_v3_A : (∀ (_v2_index : (Fin (Nat.succ _v1_length))), Sort u258_0)) (_v4_head : (_v3_A
    (Fin.fzero _v1_length))) (_v6_tail : (∀ (_v5_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v5_index)))) (_v7_index
    : (Fin (Nat.succ _v1_length))) : (_v3_A _v7_index) :=
  (show (_v3_A _v7_index) from (match (generalizing := false) _v7_index with
| (Fin.fzero .(_v1_length)) => _v4_head
| (Fin.fsucc .(_v1_length) _v10_previous) => (_v6_tail _v10_previous)))

theorem finSucc_injective (_v1_bound : Nat) (_v2_left : (Fin _v1_bound)) (_v3_right : (Fin _v1_bound)) (_v4_equality : ((Fin.fsucc
    _v1_bound _v2_left) = (Fin.fsucc _v1_bound _v3_right))) : (_v2_left = _v3_right) :=
  (@Eq.ndrec (Fin (Nat.succ _v1_bound)) (Fin.fsucc _v1_bound _v2_left) (fun (_v5_replacement : (Fin (Nat.succ _v1_bound))) =>
    ((dependentCons _v1_bound (fun (_v6_index : (Fin (Nat.succ _v1_bound))) => (Fin _v1_bound)) _v2_left (fun (_v7_index : (Fin
    _v1_bound)) => _v7_index) (Fin.fsucc _v1_bound _v2_left)) = (dependentCons _v1_bound (fun (_v8_index : (Fin (Nat.succ
    _v1_bound))) => (Fin _v1_bound)) _v2_left (fun (_v9_index : (Fin _v1_bound)) => _v9_index) _v5_replacement))) rfl (Fin.fsucc
    _v1_bound _v3_right) _v4_equality)

theorem finZero_ne_succ (_v1_bound : Nat) (_v2_index : (Fin _v1_bound)) (_v3_equality : ((Fin.fzero _v1_bound) = (Fin.fsucc _v1_bound _v2_index))) : False :=
  (natSucc_ne_zero (finValue _v1_bound _v2_index) (@Eq.ndrec Nat Nat.zero (fun (_v4_replacement : Nat) => (@Eq Nat _v4_replacement
    Nat.zero)) rfl (Nat.succ (finValue _v1_bound _v2_index)) (@Eq.ndrec (Fin (Nat.succ _v1_bound)) (Fin.fzero _v1_bound) (fun
    (_v5_replacement : (Fin (Nat.succ _v1_bound))) => (@Eq Nat (finValue (Nat.succ _v1_bound) (Fin.fzero _v1_bound)) (finValue
    (Nat.succ _v1_bound) _v5_replacement))) rfl (Fin.fsucc _v1_bound _v2_index) _v3_equality)))

theorem finValue_fsucc (_v1_bound : Nat) (_v2_index : (Fin _v1_bound)) : ((finValue (Nat.succ _v1_bound) (Fin.fsucc _v1_bound
    _v2_index)) = (Nat.succ (finValue _v1_bound _v2_index))) :=
  rfl

theorem finValue_fzero (_v1_bound : Nat) : ((finValue (Nat.succ _v1_bound) (Fin.fzero _v1_bound)) = Nat.zero) :=
  rfl

theorem natCompareLT (_v1_a : Nat) (_v2_b : Nat) : (Or (NatLT _v1_a _v2_b) (NatLE _v2_b _v1_a)) :=
  ((@dttRec_Nat (fun (_v3_scrutinee : Nat) => (∀ (_v4_b : Nat), (Or (NatLT _v3_scrutinee _v4_b) (NatLE _v4_b _v3_scrutinee))))
    (fun (_v5_b : Nat) => (@dttRec_Nat (fun (_v6_scrutinee : Nat) => (Or (NatLT Nat.zero _v6_scrutinee) (NatLE _v6_scrutinee
    Nat.zero))) (@Or.inr (NatLT Nat.zero Nat.zero) (NatLE Nat.zero Nat.zero) (NatLE.zeroLE Nat.zero)) (fun (_v7_previous : Nat) =>
    (fun (_v8_induction : (Or (NatLT Nat.zero _v7_previous) (NatLE _v7_previous Nat.zero))) => (@Or.inl (NatLT Nat.zero (Nat.succ
    _v7_previous)) (NatLE (Nat.succ _v7_previous) Nat.zero) (NatLE.succLE Nat.zero _v7_previous (NatLE.zeroLE _v7_previous)))))
    _v5_b)) (fun (_v9_previous : Nat) => (fun (_v11_induction : (∀ (_v10_b : Nat), (Or (NatLT _v9_previous _v10_b) (NatLE _v10_b
    _v9_previous)))) => (fun (_v12_b : Nat) => (@dttRec_Nat (fun (_v13_scrutinee : Nat) => (Or (NatLT (Nat.succ _v9_previous)
    _v13_scrutinee) (NatLE _v13_scrutinee (Nat.succ _v9_previous)))) (@Or.inr (NatLT (Nat.succ _v9_previous) Nat.zero) (NatLE
    Nat.zero (Nat.succ _v9_previous)) (NatLE.zeroLE (Nat.succ _v9_previous))) (fun (_v14_previous : Nat) => (fun (_v15_induction :
    (Or (NatLT (Nat.succ _v9_previous) _v14_previous) (NatLE _v14_previous (Nat.succ _v9_previous)))) => (Or.elim (_v11_induction
    _v14_previous) (fun (_v16_less : (NatLT _v9_previous _v14_previous)) => (@Or.inl (NatLT (Nat.succ _v9_previous) (Nat.succ
    _v14_previous)) (NatLE (Nat.succ _v14_previous) (Nat.succ _v9_previous)) (NatLE.succLE (Nat.succ _v9_previous) _v14_previous
    _v16_less))) (fun (_v17_reversed : (NatLE _v14_previous _v9_previous)) => (@Or.inr (NatLT (Nat.succ _v9_previous) (Nat.succ
    _v14_previous)) (NatLE (Nat.succ _v14_previous) (Nat.succ _v9_previous)) (NatLE.succLE _v14_previous _v9_previous
    _v17_reversed)))))) _v12_b)))) _v1_a) _v2_b)

theorem mul_succ (_v1_m : Nat) (_v2_n : Nat) : ((mul _v1_m (Nat.succ _v2_n)) = (add (mul _v1_m _v2_n) _v1_m)) :=
  rfl

theorem finValue_lt (_v1_bound : Nat) (_v2_index : (Fin _v1_bound)) : (NatLT (finValue _v1_bound _v2_index) _v1_bound) :=
  (@Fin.rec (fun (_v3_bound : Nat) (_v4_index : (Fin _v3_bound)) => (NatLT (finValue _v3_bound _v4_index) _v3_bound)) (fun
    (_v5_bound : Nat) => (NatLE.succLE Nat.zero _v5_bound (NatLE.zeroLE _v5_bound))) (fun (_v6_bound : Nat) => (fun (_v7_previous
    : (Fin _v6_bound)) => (fun (_v8_induction : (NatLT (finValue _v6_bound _v7_previous) _v6_bound)) => (NatLE.succLE (Nat.succ
    (finValue _v6_bound _v7_previous)) _v6_bound _v8_induction)))) _v1_bound _v2_index)

theorem pow_zero (_v1_base : Nat) : ((pow _v1_base Nat.zero) = (Nat.succ Nat.zero)) :=
  rfl

def enumIndex (_v1_A : Type) (_v2_enumeration : (Enumeration _v1_A)) (_v3_value : _v1_A) : (Fin (enumSize _v1_A _v2_enumeration)) :=
  ((PSigma.fst (PSigma.snd (PSigma.snd _v2_enumeration))) _v3_value)

theorem enumAt_enumIndex (_v1_A : Type) (_v2_enumeration : (Enumeration _v1_A)) (_v3_value : _v1_A) : ((enumAt _v1_A
    _v2_enumeration (enumIndex _v1_A _v2_enumeration _v3_value)) = _v3_value) :=
  ((And.right (PSigma.snd (PSigma.snd (PSigma.snd _v2_enumeration)))) _v3_value)

theorem enumIndex_enumAt (_v1_A : Type) (_v2_enumeration : (Enumeration _v1_A)) (_v3_index : (Fin (enumSize _v1_A
    _v2_enumeration))) : ((enumIndex _v1_A _v2_enumeration (enumAt _v1_A _v2_enumeration _v3_index)) = _v3_index) :=
  ((And.left (PSigma.snd (PSigma.snd (PSigma.snd _v2_enumeration)))) _v3_index)

theorem filteredFalse_ne_true (_v1_impossible : (false = true)) : False :=
  (natSucc_ne_zero Nat.zero (@Eq.ndrec Bool false (fun (_v2_result : Bool) => ((XMLPrimitives.ifThenElse false Nat.zero (Nat.succ
    Nat.zero)) = (XMLPrimitives.ifThenElse _v2_result Nat.zero (Nat.succ Nat.zero)))) rfl true _v1_impossible))

theorem add_zero (_v1_n : Nat) : ((add _v1_n Nat.zero) = _v1_n) :=
  rfl

theorem natLE_antisymm (_v1_a : Nat) (_v2_b : Nat) (_v3_forward : (NatLE _v1_a _v2_b)) (_v4_backward : (NatLE _v2_b _v1_a)) : (_v1_a = _v2_b) :=
  ((@NatLE.rec (fun (_v5_lower : Nat) (_v6_upper : Nat) (_v7_evidence : (NatLE _v5_lower _v6_upper)) => ((∀ (_v8_reverseEvidence :
    (NatLE _v6_upper _v5_lower)), (_v5_lower = _v6_upper)) : Prop)) (fun (_v9_bound : Nat) => (fun (_v10_reverseEvidence : (NatLE
    _v9_bound Nat.zero)) => (@Eq.ndrec Nat _v9_bound (fun (_v11_replacement : Nat) => (@Eq Nat _v11_replacement _v9_bound)) rfl
    Nat.zero (natLE_zero_eq _v9_bound _v10_reverseEvidence)))) (fun (_v12_lowerPrevious : Nat) => (fun (_v13_upperPrevious : Nat)
    => (fun (_v14_previousEvidence : (NatLE _v12_lowerPrevious _v13_upperPrevious)) => (fun (_v16_induction : ((∀
    (_v15_reverseEvidence : (NatLE _v13_upperPrevious _v12_lowerPrevious)), (_v12_lowerPrevious = _v13_upperPrevious)) : Prop)) =>
    (fun (_v17_reverseEvidence : (NatLE (Nat.succ _v13_upperPrevious) (Nat.succ _v12_lowerPrevious))) => (@Eq.ndrec Nat
    _v12_lowerPrevious (fun (_v18_replacement : Nat) => ((Nat.succ _v12_lowerPrevious) = (Nat.succ _v18_replacement))) rfl
    _v13_upperPrevious (_v16_induction (natLE_succ_inv _v13_upperPrevious _v12_lowerPrevious _v17_reverseEvidence)))))))) _v1_a
    _v2_b _v3_forward) _v4_backward)

def sumNat (_v1_length : Nat) (_v2_values : (Array Nat _v1_length)) : Nat :=
  ((@dttRec_Nat (fun (_v3_n : Nat) => (∀ (_v4_values : (Array Nat _v3_n)), Nat)) (fun (_v5_values : (Array Nat Nat.zero)) =>
    Nat.zero) (fun (_v6_previous : Nat) => (fun (_v8_induction : (∀ (_v7_values : (Array Nat _v6_previous)), Nat)) => (fun
    (_v9_values : (Array Nat (Nat.succ _v6_previous))) => (add (_v8_induction (fun (_v10_index : (Fin _v6_previous)) =>
    (_v9_values (Fin.fsucc _v6_previous _v10_index)))) (_v9_values (Fin.fzero _v6_previous)))))) _v1_length) _v2_values)

def finiteIndexFromStrictBound (_v1_bound : Nat) (_v2_degree : Nat) (_v3_inside : (NatLT _v2_degree _v1_bound)) : (Fin _v1_bound) :=
  ((@dttRec_Nat (fun (_v4_count : Nat) => (∀ (_v5_value : Nat), (∀ (_v6_inside : (NatLT _v5_value _v4_count)), (Fin _v4_count))))
    (fun (_v7_value : Nat) => (fun (_v8_inside : (NatLT _v7_value Nat.zero)) => (@False.elim (Fin Nat.zero) ((natSucc_ne_zero
    _v7_value) (natLE_zero_eq (Nat.succ _v7_value) _v8_inside))))) (fun (_v9_count : Nat) => (fun (_v12_induction : (∀ (_v10_value
    : Nat), (∀ (_v11_inside : (NatLT _v10_value _v9_count)), (Fin _v9_count)))) => (fun (_v13_value : Nat) => (@dttRec_Nat (fun
    (_v14_count : Nat) => (∀ (_v15_inside : (NatLT _v14_count (Nat.succ _v9_count))), (Fin (Nat.succ _v9_count)))) (fun
    (_v16_inside : (NatLT Nat.zero (Nat.succ _v9_count))) => (Fin.fzero _v9_count)) (fun (_v17_count : Nat) => (fun
    (_v19_induction : (∀ (_v18_inside : (NatLT _v17_count (Nat.succ _v9_count))), (Fin (Nat.succ _v9_count)))) => (fun
    (_v20_inside : (NatLT (Nat.succ _v17_count) (Nat.succ _v9_count))) => (Fin.fsucc _v9_count (_v12_induction _v17_count
    (natLE_succ_inv (Nat.succ _v17_count) _v9_count _v20_inside)))))) _v13_value)))) _v1_bound) _v2_degree _v3_inside)

theorem finiteIndexFromStrictBound_value (_v1_bound : Nat) (_v2_degree : Nat) (_v3_inside : (NatLT _v2_degree _v1_bound)) :
    ((finValue _v1_bound (finiteIndexFromStrictBound _v1_bound _v2_degree _v3_inside)) = _v2_degree) :=
  ((@dttRec_Nat (fun (_v4_count : Nat) => ((∀ (_v5_value : Nat), ((∀ (_v6_inside : (NatLT _v5_value _v4_count)), ((finValue
    _v4_count (finiteIndexFromStrictBound _v4_count _v5_value _v6_inside)) = _v5_value)) : Prop)) : Prop)) (fun (_v7_value : Nat)
    => (fun (_v8_inside : (NatLT _v7_value Nat.zero)) => (@False.elim ((finValue Nat.zero (finiteIndexFromStrictBound Nat.zero
    _v7_value _v8_inside)) = _v7_value) ((natSucc_ne_zero _v7_value) (natLE_zero_eq (Nat.succ _v7_value) _v8_inside))))) (fun
    (_v9_count : Nat) => (fun (_v12_induction : ((∀ (_v10_value : Nat), ((∀ (_v11_inside : (NatLT _v10_value _v9_count)),
    ((finValue _v9_count (finiteIndexFromStrictBound _v9_count _v10_value _v11_inside)) = _v10_value)) : Prop)) : Prop)) => (fun
    (_v13_value : Nat) => (@dttRec_Nat (fun (_v14_count : Nat) => ((∀ (_v15_inside : (NatLT _v14_count (Nat.succ _v9_count))),
    ((finValue (Nat.succ _v9_count) (finiteIndexFromStrictBound (Nat.succ _v9_count) _v14_count _v15_inside)) = _v14_count)) :
    Prop)) (fun (_v16_inside : (NatLT Nat.zero (Nat.succ _v9_count))) => rfl) (fun (_v17_count : Nat) => (fun (_v19_induction :
    ((∀ (_v18_inside : (NatLT _v17_count (Nat.succ _v9_count))), ((finValue (Nat.succ _v9_count) (finiteIndexFromStrictBound
    (Nat.succ _v9_count) _v17_count _v18_inside)) = _v17_count)) : Prop)) => (fun (_v20_inside : (NatLT (Nat.succ _v17_count)
    (Nat.succ _v9_count))) => (@Eq.ndrec Nat (finValue _v9_count (finiteIndexFromStrictBound _v9_count _v17_count (natLE_succ_inv
    (Nat.succ _v17_count) _v9_count _v20_inside))) (fun (_v21_endpoint : Nat) => ((Nat.succ (finValue _v9_count
    (finiteIndexFromStrictBound _v9_count _v17_count (natLE_succ_inv (Nat.succ _v17_count) _v9_count _v20_inside)))) = (Nat.succ
    _v21_endpoint))) rfl _v17_count (_v12_induction _v17_count (natLE_succ_inv (Nat.succ _v17_count) _v9_count _v20_inside))))))
    _v13_value)))) _v1_bound) _v2_degree _v3_inside)

theorem finOneUnique (_v1_index : (Fin (Nat.succ Nat.zero))) : ((Fin.fzero Nat.zero) = _v1_index) :=
  (show ((Fin.fzero Nat.zero) = _v1_index) from (match (generalizing := false) _v1_index with
| (Fin.fzero .(Nat.zero)) => rfl
| (Fin.fsucc .(Nat.zero) _v4_previous) => (finZeroElim ((Fin.fzero Nat.zero) = (Fin.fsucc Nat.zero _v4_previous)) _v4_previous)))

abbrev Injective (_v1_A : Type) (_v2_B : Type) (_v4_mapping : (∀ (_v3_argument : _v1_A), _v2_B)) : Prop :=
  ((∀ (_v5_left : _v1_A), ((∀ (_v6_right : _v1_A), ((((_v4_mapping _v5_left) = (_v4_mapping _v6_right)) → (_v5_left = _v6_right)) : Prop)) : Prop)) : Prop)

def finExtend (_v1_small : Nat) (_v2_large : Nat) (_v4_mapping : (∀ (_v3_argument : (Fin _v1_small)), (Fin _v2_large))) (_v5_index
    : (Fin (Nat.succ _v1_small))) : (Fin (Nat.succ _v2_large)) :=
  (dependentCons _v1_small (fun (_v6_index : (Fin (Nat.succ _v1_small))) => (Fin (Nat.succ _v2_large))) (Fin.fzero _v2_large) (fun
    (_v7_index : (Fin _v1_small)) => (Fin.fsucc _v2_large (_v4_mapping _v7_index))) _v5_index)

theorem finExtend_injective (_v1_small : Nat) (_v2_large : Nat) (_v4_mapping : (∀ (_v3_argument : (Fin _v1_small)), (Fin
    _v2_large))) (_v5_mappingInjective : (Injective (Fin _v1_small) (Fin _v2_large) _v4_mapping)) : (Injective (Fin (Nat.succ
    _v1_small)) (Fin (Nat.succ _v2_large)) (fun (_v6_index : (Fin (Nat.succ _v1_small))) => (finExtend _v1_small _v2_large
    _v4_mapping _v6_index))) :=
  (fun (_v7_left : (Fin (Nat.succ _v1_small))) => (show ((∀ (_v8_right : (Fin (Nat.succ _v1_small))), (((((fun (_v9_index : (Fin
    (Nat.succ _v1_small))) => (finExtend _v1_small _v2_large _v4_mapping _v9_index)) _v7_left) = ((fun (_v10_index : (Fin
    (Nat.succ _v1_small))) => (finExtend _v1_small _v2_large _v4_mapping _v10_index)) _v8_right)) → (_v7_left = _v8_right)) :
    Prop)) : Prop) from (match (generalizing := false) _v7_left with
| (Fin.fzero .(_v1_small)) => (fun (_v12_right : (Fin (Nat.succ _v1_small))) => (show (((((fun (_v13_index : (Fin (Nat.succ
    _v1_small))) => (finExtend _v1_small _v2_large _v4_mapping _v13_index)) (Fin.fzero _v1_small)) = ((fun (_v14_index : (Fin
    (Nat.succ _v1_small))) => (finExtend _v1_small _v2_large _v4_mapping _v14_index)) _v12_right)) → ((Fin.fzero _v1_small) =
    _v12_right)) : Prop) from (match (generalizing := false) _v12_right with
| (Fin.fzero .(_v1_small)) => (fun (_v16_equality : ((Fin.fzero _v2_large) = (Fin.fzero _v2_large))) => rfl)
| (Fin.fsucc .(_v1_small) _v18_previous) => (fun (_v19_equality : ((Fin.fzero _v2_large) = (Fin.fsucc _v2_large (_v4_mapping
    _v18_previous)))) => (@False.elim ((Fin.fzero _v1_small) = (Fin.fsucc _v1_small _v18_previous)) (finZero_ne_succ _v2_large
    (_v4_mapping _v18_previous) _v19_equality))))))
| (Fin.fsucc .(_v1_small) _v21_previous) => (fun (_v22_right : (Fin (Nat.succ _v1_small))) => (show (((((fun (_v23_index : (Fin
    (Nat.succ _v1_small))) => (finExtend _v1_small _v2_large _v4_mapping _v23_index)) (Fin.fsucc _v1_small _v21_previous)) = ((fun
    (_v24_index : (Fin (Nat.succ _v1_small))) => (finExtend _v1_small _v2_large _v4_mapping _v24_index)) _v22_right)) →
    ((Fin.fsucc _v1_small _v21_previous) = _v22_right)) : Prop) from (match (generalizing := false) _v22_right with
| (Fin.fzero .(_v1_small)) => (fun (_v26_equality : ((Fin.fsucc _v2_large (_v4_mapping _v21_previous)) = (Fin.fzero _v2_large)))
    => (@False.elim ((Fin.fsucc _v1_small _v21_previous) = (Fin.fzero _v1_small)) (finZero_ne_succ _v2_large (_v4_mapping
    _v21_previous) (@Eq.ndrec (Fin (Nat.succ _v2_large)) (Fin.fsucc _v2_large (_v4_mapping _v21_previous)) (fun (_v27_replacement
    : (Fin (Nat.succ _v2_large))) => (@Eq (Fin (Nat.succ _v2_large)) _v27_replacement (Fin.fsucc _v2_large (_v4_mapping
    _v21_previous)))) rfl (Fin.fzero _v2_large) _v26_equality))))
| (Fin.fsucc .(_v1_small) _v29_previous) => (fun (_v30_equality : ((Fin.fsucc _v2_large (_v4_mapping _v21_previous)) = (Fin.fsucc
    _v2_large (_v4_mapping _v29_previous)))) => (@Eq.ndrec (Fin _v1_small) _v21_previous (fun (_v31_replacement : (Fin _v1_small))
    => ((Fin.fsucc _v1_small _v21_previous) = (Fin.fsucc _v1_small _v31_replacement))) rfl _v29_previous (_v5_mappingInjective
    _v21_previous _v29_previous (finSucc_injective _v2_large (_v4_mapping _v21_previous) (_v4_mapping _v29_previous)
    _v30_equality))))))))))

abbrev FinitePresentation (_v1_A : Type) (_v4_relation : (∀ (_v2_left : _v1_A) (_v3_right : _v1_A), Prop)) : Type _ :=
  (PSigma (fun (_v5_size : Nat) => (PSigma (fun (_v7_decode : (∀ (_v6_index : (Fin _v5_size)), _v1_A)) => (PSigma (fun (_v9_encode
    : (∀ (_v8_value : _v1_A), (Fin _v5_size))) => (And ((∀ (_v10_index : (Fin _v5_size)), ((_v9_encode (_v7_decode _v10_index)) =
    _v10_index)) : Prop) (And ((∀ (_v11_value : _v1_A), (_v4_relation (_v7_decode (_v9_encode _v11_value)) _v11_value)) : Prop)
    ((∀ (_v12_left : _v1_A), ((∀ (_v13_right : _v1_A), (((_v4_relation _v12_left _v13_right) → ((_v9_encode _v12_left) =
    (_v9_encode _v13_right))) : Prop)) : Prop)) : Prop)))))))))

def dependentPresentationEmpty (_v2_A : (∀ (_v1_index : (Fin Nat.zero)), Type)) (_v6_relation : (∀ (_v3_index : (Fin Nat.zero))
    (_v4_left : (_v2_A _v3_index)) (_v5_right : (_v2_A _v3_index)), Prop)) : (FinitePresentation (∀ (_v7_index : (Fin Nat.zero)),
    (_v2_A _v7_index)) (fun (_v9_left : (∀ (_v8_index : (Fin Nat.zero)), (_v2_A _v8_index))) (_v11_right : (∀ (_v10_index : (Fin
    Nat.zero)), (_v2_A _v10_index))) => ((∀ (_v12_index : (Fin Nat.zero)), (_v6_relation _v12_index (_v9_left _v12_index)
    (_v11_right _v12_index))) : Prop))) :=
  (PSigma.mk (Nat.succ Nat.zero) (PSigma.mk (fun (_v13_code : (Fin (Nat.succ Nat.zero))) => (fun (_v14_index : (Fin Nat.zero)) =>
    (finZeroElim (_v2_A _v14_index) _v14_index))) (PSigma.mk (fun (_v16_values : (∀ (_v15_index : (Fin Nat.zero)), (_v2_A
    _v15_index))) => (Fin.fzero Nat.zero)) (And.intro (fun (_v17_code : (Fin (Nat.succ Nat.zero))) => (finOneUnique _v17_code))
    (And.intro (fun (_v19_values : (∀ (_v18_index : (Fin Nat.zero)), (_v2_A _v18_index))) => (fun (_v20_index : (Fin Nat.zero)) =>
    (finZeroElim (_v6_relation _v20_index (finZeroElim (_v2_A _v20_index) _v20_index) (_v19_values _v20_index)) _v20_index))) (fun
    (_v22_left : (∀ (_v21_index : (Fin Nat.zero)), (_v2_A _v21_index))) => (fun (_v24_right : (∀ (_v23_index : (Fin Nat.zero)),
    (_v2_A _v23_index))) => (fun (_v26_related : ((∀ (_v25_index : (Fin Nat.zero)), (_v6_relation _v25_index (_v22_left
    _v25_index) (_v24_right _v25_index))) : Prop)) => rfl))))))))

def dependentPresentationCodes (_v1_length : Nat) (_v3_A : (∀ (_v2_index : (Fin (Nat.succ _v1_length))), Type)) (_v7_relation : (∀
    (_v4_index : (Fin (Nat.succ _v1_length))) (_v5_left : (_v3_A _v4_index)) (_v6_right : (_v3_A _v4_index)), Prop)) (_v10_head :
    (FinitePresentation (_v3_A (Fin.fzero _v1_length)) (fun (_v8_left : (_v3_A (Fin.fzero _v1_length))) (_v9_right : (_v3_A
    (Fin.fzero _v1_length))) => (_v7_relation (Fin.fzero _v1_length) _v8_left _v9_right)))) (_v17_tail : (FinitePresentation (∀
    (_v11_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v11_index))) (fun (_v13_left : (∀ (_v12_index : (Fin
    _v1_length)), (_v3_A (Fin.fsucc _v1_length _v12_index)))) (_v15_right : (∀ (_v14_index : (Fin _v1_length)), (_v3_A (Fin.fsucc
    _v1_length _v14_index)))) => ((∀ (_v16_index : (Fin _v1_length)), (_v7_relation (Fin.fsucc _v1_length _v16_index) (_v13_left
    _v16_index) (_v15_right _v16_index))) : Prop)))) (_v19_values : (∀ (_v18_index : (Fin (Nat.succ _v1_length))), (_v3_A
    _v18_index))) : (PSigma (fun (_v20_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail)))) :=
  (PSigma.mk ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) (_v19_values (Fin.fzero _v1_length))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v17_tail))) (fun (_v21_index : (Fin _v1_length)) => (_v19_values (Fin.fsucc _v1_length _v21_index)))))

theorem dependentPresentationCodesRespect (_v1_length : Nat) (_v3_A : (∀ (_v2_index : (Fin (Nat.succ _v1_length))), Type))
    (_v7_relation : (∀ (_v4_index : (Fin (Nat.succ _v1_length))) (_v5_left : (_v3_A _v4_index)) (_v6_right : (_v3_A _v4_index)),
    Prop)) (_v10_head : (FinitePresentation (_v3_A (Fin.fzero _v1_length)) (fun (_v8_left : (_v3_A (Fin.fzero _v1_length)))
    (_v9_right : (_v3_A (Fin.fzero _v1_length))) => (_v7_relation (Fin.fzero _v1_length) _v8_left _v9_right)))) (_v17_tail :
    (FinitePresentation (∀ (_v11_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v11_index))) (fun (_v13_left : (∀
    (_v12_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v12_index)))) (_v15_right : (∀ (_v14_index : (Fin _v1_length)),
    (_v3_A (Fin.fsucc _v1_length _v14_index)))) => ((∀ (_v16_index : (Fin _v1_length)), (_v7_relation (Fin.fsucc _v1_length
    _v16_index) (_v13_left _v16_index) (_v15_right _v16_index))) : Prop)))) (_v19_left : (∀ (_v18_index : (Fin (Nat.succ
    _v1_length))), (_v3_A _v18_index))) (_v21_right : (∀ (_v20_index : (Fin (Nat.succ _v1_length))), (_v3_A _v20_index)))
    (_v23_related : ((∀ (_v22_index : (Fin (Nat.succ _v1_length))), (_v7_relation _v22_index (_v19_left _v22_index) (_v21_right
    _v22_index))) : Prop)) : ((dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail _v19_left) =
    (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail _v21_right)) :=
  (@Eq.ndrec (PSigma (fun (_v24_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail)))) ((fun (_v26_typedCodePair
    : (PSigma (fun (_v25_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => _v26_typedCodePair)
    (PSigma.mk ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) (_v21_right (Fin.fzero _v1_length))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v17_tail))) (fun (_v27_index : (Fin _v1_length)) => (_v19_left (Fin.fsucc _v1_length _v27_index)))))) (fun
    (_v29_replacement : (PSigma (fun (_v28_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => (@Eq
    (PSigma (fun (_v24_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail)))) ((fun (_v31_typedCodePair : (PSigma
    (fun (_v30_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => _v31_typedCodePair) (PSigma.mk
    ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) (_v19_left (Fin.fzero _v1_length))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v17_tail))) (fun (_v32_index : (Fin _v1_length)) => (_v19_left (Fin.fsucc _v1_length _v32_index)))))) _v29_replacement))
    (@Eq.ndrec (Fin (PSigma.fst _v10_head)) ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) (_v19_left (Fin.fzero _v1_length)))
    (fun (_v33_replacement : (Fin (PSigma.fst _v10_head))) => (@Eq (PSigma (fun (_v24_first : (Fin (PSigma.fst _v10_head))) =>
    (Fin (PSigma.fst _v17_tail)))) ((fun (_v35_typedCodePair : (PSigma (fun (_v34_first : (Fin (PSigma.fst _v10_head))) => (Fin
    (PSigma.fst _v17_tail))))) => _v35_typedCodePair) (PSigma.mk ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) (_v19_left
    (Fin.fzero _v1_length))) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_tail))) (fun (_v36_index : (Fin _v1_length)) => (_v19_left
    (Fin.fsucc _v1_length _v36_index)))))) ((fun (_v38_typedCodePair : (PSigma (fun (_v37_first : (Fin (PSigma.fst _v10_head))) =>
    (Fin (PSigma.fst _v17_tail))))) => _v38_typedCodePair) (PSigma.mk _v33_replacement ((PSigma.fst (PSigma.snd (PSigma.snd
    _v17_tail))) (fun (_v39_index : (Fin _v1_length)) => (_v19_left (Fin.fsucc _v1_length _v39_index)))))))) rfl ((PSigma.fst
    (PSigma.snd (PSigma.snd _v10_head))) (_v21_right (Fin.fzero _v1_length))) ((And.right (And.right (PSigma.snd (PSigma.snd
    (PSigma.snd _v10_head))))) (_v19_left (Fin.fzero _v1_length)) (_v21_right (Fin.fzero _v1_length)) (_v23_related (Fin.fzero
    _v1_length)))) ((fun (_v41_typedCodePair : (PSigma (fun (_v40_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst
    _v17_tail))))) => _v41_typedCodePair) (PSigma.mk ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) (_v21_right (Fin.fzero
    _v1_length))) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_tail))) (fun (_v42_index : (Fin _v1_length)) => (_v21_right (Fin.fsucc
    _v1_length _v42_index)))))) (@Eq.ndrec (Fin (PSigma.fst _v17_tail)) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_tail))) (fun
    (_v43_index : (Fin _v1_length)) => (_v19_left (Fin.fsucc _v1_length _v43_index)))) (fun (_v44_replacement : (Fin (PSigma.fst
    _v17_tail))) => (@Eq (PSigma (fun (_v24_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail)))) ((fun
    (_v46_typedCodePair : (PSigma (fun (_v45_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) =>
    _v46_typedCodePair) (PSigma.mk ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) (_v21_right (Fin.fzero _v1_length)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v17_tail))) (fun (_v47_index : (Fin _v1_length)) => (_v19_left (Fin.fsucc _v1_length
    _v47_index)))))) ((fun (_v49_typedCodePair : (PSigma (fun (_v48_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst
    _v17_tail))))) => _v49_typedCodePair) (PSigma.mk ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) (_v21_right (Fin.fzero
    _v1_length))) _v44_replacement)))) rfl ((PSigma.fst (PSigma.snd (PSigma.snd _v17_tail))) (fun (_v50_index : (Fin _v1_length))
    => (_v21_right (Fin.fsucc _v1_length _v50_index)))) ((And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd _v17_tail)))))
    (fun (_v51_index : (Fin _v1_length)) => (_v19_left (Fin.fsucc _v1_length _v51_index))) (fun (_v52_index : (Fin _v1_length)) =>
    (_v21_right (Fin.fsucc _v1_length _v52_index))) (fun (_v53_index : (Fin _v1_length)) => (_v23_related (Fin.fsucc _v1_length
    _v53_index))))))

def dependentPresentationValue (_v1_length : Nat) (_v3_A : (∀ (_v2_index : (Fin (Nat.succ _v1_length))), Type)) (_v7_relation : (∀
    (_v4_index : (Fin (Nat.succ _v1_length))) (_v5_left : (_v3_A _v4_index)) (_v6_right : (_v3_A _v4_index)), Prop)) (_v10_head :
    (FinitePresentation (_v3_A (Fin.fzero _v1_length)) (fun (_v8_left : (_v3_A (Fin.fzero _v1_length))) (_v9_right : (_v3_A
    (Fin.fzero _v1_length))) => (_v7_relation (Fin.fzero _v1_length) _v8_left _v9_right)))) (_v17_tail : (FinitePresentation (∀
    (_v11_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v11_index))) (fun (_v13_left : (∀ (_v12_index : (Fin
    _v1_length)), (_v3_A (Fin.fsucc _v1_length _v12_index)))) (_v15_right : (∀ (_v14_index : (Fin _v1_length)), (_v3_A (Fin.fsucc
    _v1_length _v14_index)))) => ((∀ (_v16_index : (Fin _v1_length)), (_v7_relation (Fin.fsucc _v1_length _v16_index) (_v13_left
    _v16_index) (_v15_right _v16_index))) : Prop)))) (_v19_code : (PSigma (fun (_v18_first : (Fin (PSigma.fst _v10_head))) => (Fin
    (PSigma.fst _v17_tail))))) : (∀ (_v20_index : (Fin (Nat.succ _v1_length))), (_v3_A _v20_index)) :=
  (fun (_v21_index : (Fin (Nat.succ _v1_length))) => (dependentCons _v1_length _v3_A ((PSigma.fst (PSigma.snd _v10_head))
    (PSigma.fst _v19_code)) ((PSigma.fst (PSigma.snd _v17_tail)) (PSigma.snd _v19_code)) _v21_index))

theorem dependentPresentationCodesValue (_v1_length : Nat) (_v3_A : (∀ (_v2_index : (Fin (Nat.succ _v1_length))), Type))
    (_v7_relation : (∀ (_v4_index : (Fin (Nat.succ _v1_length))) (_v5_left : (_v3_A _v4_index)) (_v6_right : (_v3_A _v4_index)),
    Prop)) (_v10_head : (FinitePresentation (_v3_A (Fin.fzero _v1_length)) (fun (_v8_left : (_v3_A (Fin.fzero _v1_length)))
    (_v9_right : (_v3_A (Fin.fzero _v1_length))) => (_v7_relation (Fin.fzero _v1_length) _v8_left _v9_right)))) (_v17_tail :
    (FinitePresentation (∀ (_v11_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v11_index))) (fun (_v13_left : (∀
    (_v12_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v12_index)))) (_v15_right : (∀ (_v14_index : (Fin _v1_length)),
    (_v3_A (Fin.fsucc _v1_length _v14_index)))) => ((∀ (_v16_index : (Fin _v1_length)), (_v7_relation (Fin.fsucc _v1_length
    _v16_index) (_v13_left _v16_index) (_v15_right _v16_index))) : Prop)))) (_v19_code : (PSigma (fun (_v18_first : (Fin
    (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) : ((dependentPresentationCodes _v1_length _v3_A _v7_relation
    _v10_head _v17_tail (dependentPresentationValue _v1_length _v3_A _v7_relation _v10_head _v17_tail _v19_code)) = _v19_code) :=
  (@Eq.ndrec (PSigma (fun (_v20_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail)))) ((fun (_v22_typedCodePair
    : (PSigma (fun (_v21_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => _v22_typedCodePair)
    (PSigma.mk (PSigma.fst _v19_code) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_tail))) ((PSigma.fst (PSigma.snd _v17_tail))
    (PSigma.snd _v19_code))))) (fun (_v24_replacement : (PSigma (fun (_v23_first : (Fin (PSigma.fst _v10_head))) => (Fin
    (PSigma.fst _v17_tail))))) => (@Eq (PSigma (fun (_v20_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))
    ((fun (_v26_typedCodePair : (PSigma (fun (_v25_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) =>
    _v26_typedCodePair) (PSigma.mk ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) ((PSigma.fst (PSigma.snd _v10_head))
    (PSigma.fst _v19_code))) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_tail))) ((PSigma.fst (PSigma.snd _v17_tail)) (PSigma.snd
    _v19_code))))) _v24_replacement)) (@Eq.ndrec (Fin (PSigma.fst _v10_head)) ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head)))
    ((PSigma.fst (PSigma.snd _v10_head)) (PSigma.fst _v19_code))) (fun (_v27_replacement : (Fin (PSigma.fst _v10_head))) => (@Eq
    (PSigma (fun (_v20_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail)))) ((fun (_v29_typedCodePair : (PSigma
    (fun (_v28_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => _v29_typedCodePair) (PSigma.mk
    ((PSigma.fst (PSigma.snd (PSigma.snd _v10_head))) ((PSigma.fst (PSigma.snd _v10_head)) (PSigma.fst _v19_code))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v17_tail))) ((PSigma.fst (PSigma.snd _v17_tail)) (PSigma.snd _v19_code))))) ((fun (_v31_typedCodePair
    : (PSigma (fun (_v30_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => _v31_typedCodePair)
    (PSigma.mk _v27_replacement ((PSigma.fst (PSigma.snd (PSigma.snd _v17_tail))) ((PSigma.fst (PSigma.snd _v17_tail)) (PSigma.snd
    _v19_code))))))) rfl (PSigma.fst _v19_code) ((And.left (PSigma.snd (PSigma.snd (PSigma.snd _v10_head)))) (PSigma.fst
    _v19_code))) ((fun (_v33_typedCodePair : (PSigma (fun (_v32_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst
    _v17_tail))))) => _v33_typedCodePair) (PSigma.mk (PSigma.fst _v19_code) (PSigma.snd _v19_code))) (@Eq.ndrec (Fin (PSigma.fst
    _v17_tail)) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_tail))) ((PSigma.fst (PSigma.snd _v17_tail)) (PSigma.snd _v19_code)))
    (fun (_v34_replacement : (Fin (PSigma.fst _v17_tail))) => (@Eq (PSigma (fun (_v20_first : (Fin (PSigma.fst _v10_head))) =>
    (Fin (PSigma.fst _v17_tail)))) ((fun (_v36_typedCodePair : (PSigma (fun (_v35_first : (Fin (PSigma.fst _v10_head))) => (Fin
    (PSigma.fst _v17_tail))))) => _v36_typedCodePair) (PSigma.mk (PSigma.fst _v19_code) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v17_tail))) ((PSigma.fst (PSigma.snd _v17_tail)) (PSigma.snd _v19_code))))) ((fun (_v38_typedCodePair : (PSigma (fun
    (_v37_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => _v38_typedCodePair) (PSigma.mk (PSigma.fst
    _v19_code) _v34_replacement)))) rfl (PSigma.snd _v19_code) ((And.left (PSigma.snd (PSigma.snd (PSigma.snd _v17_tail))))
    (PSigma.snd _v19_code))))

theorem dependentPresentationValueCodes (_v1_length : Nat) (_v3_A : (∀ (_v2_index : (Fin (Nat.succ _v1_length))), Type))
    (_v7_relation : (∀ (_v4_index : (Fin (Nat.succ _v1_length))) (_v5_left : (_v3_A _v4_index)) (_v6_right : (_v3_A _v4_index)),
    Prop)) (_v10_head : (FinitePresentation (_v3_A (Fin.fzero _v1_length)) (fun (_v8_left : (_v3_A (Fin.fzero _v1_length)))
    (_v9_right : (_v3_A (Fin.fzero _v1_length))) => (_v7_relation (Fin.fzero _v1_length) _v8_left _v9_right)))) (_v17_tail :
    (FinitePresentation (∀ (_v11_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v11_index))) (fun (_v13_left : (∀
    (_v12_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v12_index)))) (_v15_right : (∀ (_v14_index : (Fin _v1_length)),
    (_v3_A (Fin.fsucc _v1_length _v14_index)))) => ((∀ (_v16_index : (Fin _v1_length)), (_v7_relation (Fin.fsucc _v1_length
    _v16_index) (_v13_left _v16_index) (_v15_right _v16_index))) : Prop)))) (_v19_values : (∀ (_v18_index : (Fin (Nat.succ
    _v1_length))), (_v3_A _v18_index))) (_v20_index : (Fin (Nat.succ _v1_length))) : (_v7_relation _v20_index
    ((dependentPresentationValue _v1_length _v3_A _v7_relation _v10_head _v17_tail (dependentPresentationCodes _v1_length _v3_A
    _v7_relation _v10_head _v17_tail _v19_values)) _v20_index) (_v19_values _v20_index)) :=
  (show (_v7_relation _v20_index ((dependentPresentationValue _v1_length _v3_A _v7_relation _v10_head _v17_tail
    (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail _v19_values)) _v20_index) (_v19_values
    _v20_index)) from (match (generalizing := false) _v20_index with
| (Fin.fzero .(_v1_length)) => ((And.left (And.right (PSigma.snd (PSigma.snd (PSigma.snd _v10_head))))) (_v19_values (Fin.fzero _v1_length)))
| (Fin.fsucc .(_v1_length) _v23_previous) => (((And.left (And.right (PSigma.snd (PSigma.snd (PSigma.snd _v17_tail))))) (fun
    (_v24_index : (Fin _v1_length)) => (_v19_values (Fin.fsucc _v1_length _v24_index)))) _v23_previous)))

def dependentPresentationStep (_v1_length : Nat) (_v3_A : (∀ (_v2_index : (Fin (Nat.succ _v1_length))), Type)) (_v7_relation : (∀
    (_v4_index : (Fin (Nat.succ _v1_length))) (_v5_left : (_v3_A _v4_index)) (_v6_right : (_v3_A _v4_index)), Prop)) (_v10_head :
    (FinitePresentation (_v3_A (Fin.fzero _v1_length)) (fun (_v8_left : (_v3_A (Fin.fzero _v1_length))) (_v9_right : (_v3_A
    (Fin.fzero _v1_length))) => (_v7_relation (Fin.fzero _v1_length) _v8_left _v9_right)))) (_v17_tail : (FinitePresentation (∀
    (_v11_index : (Fin _v1_length)), (_v3_A (Fin.fsucc _v1_length _v11_index))) (fun (_v13_left : (∀ (_v12_index : (Fin
    _v1_length)), (_v3_A (Fin.fsucc _v1_length _v12_index)))) (_v15_right : (∀ (_v14_index : (Fin _v1_length)), (_v3_A (Fin.fsucc
    _v1_length _v14_index)))) => ((∀ (_v16_index : (Fin _v1_length)), (_v7_relation (Fin.fsucc _v1_length _v16_index) (_v13_left
    _v16_index) (_v15_right _v16_index))) : Prop)))) : (FinitePresentation (∀ (_v18_index : (Fin (Nat.succ _v1_length))), (_v3_A
    _v18_index)) (fun (_v20_left : (∀ (_v19_index : (Fin (Nat.succ _v1_length))), (_v3_A _v19_index))) (_v22_right : (∀
    (_v21_index : (Fin (Nat.succ _v1_length))), (_v3_A _v21_index))) => ((∀ (_v23_index : (Fin (Nat.succ _v1_length))),
    (_v7_relation _v23_index (_v20_left _v23_index) (_v22_right _v23_index))) : Prop))) :=
  ((fun (_v25_codeEquivalence : (Equiv (Fin (mul (PSigma.fst _v10_head) (PSigma.fst _v17_tail))) (PSigma (fun (_v24_first : (Fin
    (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail)))))) => (PSigma.mk (mul (PSigma.fst _v10_head) (PSigma.fst _v17_tail))
    (PSigma.mk (fun (_v26_code : (Fin (mul (PSigma.fst _v10_head) (PSigma.fst _v17_tail)))) => (dependentPresentationValue
    _v1_length _v3_A _v7_relation _v10_head _v17_tail ((PSigma.fst _v25_codeEquivalence) _v26_code))) (PSigma.mk (fun (_v28_values
    : (∀ (_v27_index : (Fin (Nat.succ _v1_length))), (_v3_A _v27_index))) => ((PSigma.fst (PSigma.snd _v25_codeEquivalence))
    (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail _v28_values))) (And.intro (fun (_v29_code : (Fin
    (mul (PSigma.fst _v10_head) (PSigma.fst _v17_tail)))) => (@Eq.ndrec (Fin (mul (PSigma.fst _v10_head) (PSigma.fst _v17_tail)))
    ((PSigma.fst (PSigma.snd _v25_codeEquivalence)) ((PSigma.fst _v25_codeEquivalence) _v29_code)) (fun (_v30_replacement : (Fin
    (mul (PSigma.fst _v10_head) (PSigma.fst _v17_tail)))) => (@Eq (Fin (mul (PSigma.fst _v10_head) (PSigma.fst _v17_tail)))
    ((PSigma.fst (PSigma.snd _v25_codeEquivalence)) (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail
    (dependentPresentationValue _v1_length _v3_A _v7_relation _v10_head _v17_tail ((PSigma.fst _v25_codeEquivalence) _v29_code))))
    _v30_replacement)) (@Eq.ndrec (PSigma (fun (_v31_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))
    (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail (dependentPresentationValue _v1_length _v3_A
    _v7_relation _v10_head _v17_tail ((PSigma.fst _v25_codeEquivalence) _v29_code))) (fun (_v33_replacement : (PSigma (fun
    (_v32_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => (@Eq (Fin (mul (PSigma.fst _v10_head)
    (PSigma.fst _v17_tail))) ((PSigma.fst (PSigma.snd _v25_codeEquivalence)) (dependentPresentationCodes _v1_length _v3_A
    _v7_relation _v10_head _v17_tail (dependentPresentationValue _v1_length _v3_A _v7_relation _v10_head _v17_tail ((PSigma.fst
    _v25_codeEquivalence) _v29_code)))) ((PSigma.fst (PSigma.snd _v25_codeEquivalence)) _v33_replacement))) rfl ((PSigma.fst
    _v25_codeEquivalence) _v29_code) (dependentPresentationCodesValue _v1_length _v3_A _v7_relation _v10_head _v17_tail
    ((PSigma.fst _v25_codeEquivalence) _v29_code))) _v29_code ((And.left (PSigma.snd (PSigma.snd _v25_codeEquivalence)))
    _v29_code))) (And.intro (fun (_v35_values : (∀ (_v34_index : (Fin (Nat.succ _v1_length))), (_v3_A _v34_index))) => (@Eq.ndrec
    (PSigma (fun (_v36_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail)))) (dependentPresentationCodes
    _v1_length _v3_A _v7_relation _v10_head _v17_tail _v35_values) (fun (_v38_replacement : (PSigma (fun (_v37_first : (Fin
    (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => ((∀ (_v39_index : (Fin (Nat.succ _v1_length))), (_v7_relation
    _v39_index ((dependentPresentationValue _v1_length _v3_A _v7_relation _v10_head _v17_tail _v38_replacement) _v39_index)
    (_v35_values _v39_index))) : Prop)) (fun (_v40_index : (Fin (Nat.succ _v1_length))) => (dependentPresentationValueCodes
    _v1_length _v3_A _v7_relation _v10_head _v17_tail _v35_values _v40_index)) ((PSigma.fst _v25_codeEquivalence) ((PSigma.fst
    (PSigma.snd _v25_codeEquivalence)) (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail
    _v35_values))) (@Eq.ndrec (PSigma (fun (_v41_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst _v17_tail))))
    ((PSigma.fst _v25_codeEquivalence) ((PSigma.fst (PSigma.snd _v25_codeEquivalence)) (dependentPresentationCodes _v1_length
    _v3_A _v7_relation _v10_head _v17_tail _v35_values))) (fun (_v43_replacement : (PSigma (fun (_v42_first : (Fin (PSigma.fst
    _v10_head))) => (Fin (PSigma.fst _v17_tail))))) => (@Eq (PSigma (fun (_v41_first : (Fin (PSigma.fst _v10_head))) => (Fin
    (PSigma.fst _v17_tail)))) _v43_replacement ((PSigma.fst _v25_codeEquivalence) ((PSigma.fst (PSigma.snd _v25_codeEquivalence))
    (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail _v35_values))))) rfl (dependentPresentationCodes
    _v1_length _v3_A _v7_relation _v10_head _v17_tail _v35_values) ((And.right (PSigma.snd (PSigma.snd _v25_codeEquivalence)))
    (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail _v35_values))))) (fun (_v45_left : (∀
    (_v44_index : (Fin (Nat.succ _v1_length))), (_v3_A _v44_index))) => (fun (_v47_right : (∀ (_v46_index : (Fin (Nat.succ
    _v1_length))), (_v3_A _v46_index))) => (fun (_v49_related : ((∀ (_v48_index : (Fin (Nat.succ _v1_length))), (_v7_relation
    _v48_index (_v45_left _v48_index) (_v47_right _v48_index))) : Prop)) => (@Eq.ndrec (PSigma (fun (_v50_first : (Fin (PSigma.fst
    _v10_head))) => (Fin (PSigma.fst _v17_tail)))) (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail
    _v45_left) (fun (_v52_replacement : (PSigma (fun (_v51_first : (Fin (PSigma.fst _v10_head))) => (Fin (PSigma.fst
    _v17_tail))))) => (((PSigma.fst (PSigma.snd _v25_codeEquivalence)) (dependentPresentationCodes _v1_length _v3_A _v7_relation
    _v10_head _v17_tail _v45_left)) = ((PSigma.fst (PSigma.snd _v25_codeEquivalence)) _v52_replacement))) rfl
    (dependentPresentationCodes _v1_length _v3_A _v7_relation _v10_head _v17_tail _v47_right) (dependentPresentationCodesRespect
    _v1_length _v3_A _v7_relation _v10_head _v17_tail _v45_left _v47_right _v49_related))))))))))) (finProductEquiv (PSigma.fst
    _v10_head) (PSigma.fst _v17_tail)))

def equalityPresentation (_v1_A : Type) (_v2_enumeration : (Enumeration _v1_A)) : (FinitePresentation _v1_A (fun (_v3_left :
    _v1_A) (_v4_right : _v1_A) => (_v3_left = _v4_right))) :=
  (PSigma.mk (enumSize _v1_A _v2_enumeration) (PSigma.mk (fun (_v5_index : (Fin (enumSize _v1_A _v2_enumeration))) => (enumAt
    _v1_A _v2_enumeration _v5_index)) (PSigma.mk (fun (_v6_value : _v1_A) => (enumIndex _v1_A _v2_enumeration _v6_value))
    (And.intro (fun (_v7_index : (Fin (enumSize _v1_A _v2_enumeration))) => (enumIndex_enumAt _v1_A _v2_enumeration _v7_index))
    (And.intro (fun (_v8_value : _v1_A) => (enumAt_enumIndex _v1_A _v2_enumeration _v8_value)) (fun (_v9_left : _v1_A) => (fun
    (_v10_right : _v1_A) => (fun (_v11_equalValues : (_v9_left = _v10_right)) => (@Eq.ndrec _v1_A _v9_left (fun (_v12_endpoint :
    _v1_A) => ((enumIndex _v1_A _v2_enumeration _v9_left) = (enumIndex _v1_A _v2_enumeration _v12_endpoint))) rfl _v10_right
    _v11_equalValues)))))))))

theorem finite_orbit_power_addition (_v1_base : Nat) (_v2_firstExponent : Nat) (_v3_secondExponent : Nat) : ((pow _v1_base (add
    _v2_firstExponent _v3_secondExponent)) = (mul (pow _v1_base _v2_firstExponent) (pow _v1_base _v3_secondExponent))) :=
  (@dttRec_Nat (fun (_v4_count : Nat) => ((pow _v1_base (add _v2_firstExponent _v4_count)) = (mul (pow _v1_base _v2_firstExponent)
    (pow _v1_base _v4_count)))) (@Eq.ndrec Nat (pow _v1_base _v2_firstExponent) (fun (_v5_endpoint : Nat) => (@Eq Nat (pow
    _v1_base (add _v2_firstExponent Nat.zero)) _v5_endpoint)) (@Eq.ndrec Nat (add _v2_firstExponent Nat.zero) (fun (_v6_endpoint :
    Nat) => (@Eq Nat (pow _v1_base (add _v2_firstExponent Nat.zero)) (pow _v1_base _v6_endpoint))) rfl _v2_firstExponent (add_zero
    _v2_firstExponent)) (mul (pow _v1_base _v2_firstExponent) (Nat.succ Nat.zero)) (@Eq.ndrec Nat (mul (pow _v1_base
    _v2_firstExponent) (Nat.succ Nat.zero)) (fun (_v7_endpoint : Nat) => (@Eq Nat _v7_endpoint (mul (pow _v1_base
    _v2_firstExponent) (Nat.succ Nat.zero)))) rfl (pow _v1_base _v2_firstExponent) (@Eq.ndrec Nat (mul (Nat.succ Nat.zero) (pow
    _v1_base _v2_firstExponent)) (fun (_v8_endpoint : Nat) => (@Eq Nat (mul (pow _v1_base _v2_firstExponent) (Nat.succ Nat.zero))
    _v8_endpoint)) (mul_comm (pow _v1_base _v2_firstExponent) (Nat.succ Nat.zero)) (pow _v1_base _v2_firstExponent) (one_mul (pow
    _v1_base _v2_firstExponent))))) (fun (_v9_count : Nat) => (fun (_v10_induction : ((pow _v1_base (add _v2_firstExponent
    _v9_count)) = (mul (pow _v1_base _v2_firstExponent) (pow _v1_base _v9_count)))) => (@Eq.ndrec Nat (pow _v1_base (Nat.succ (add
    _v2_firstExponent _v9_count))) (fun (_v11_endpoint : Nat) => (@Eq Nat (pow _v1_base (add _v2_firstExponent (Nat.succ
    _v9_count))) _v11_endpoint)) (@Eq.ndrec Nat (add _v2_firstExponent (Nat.succ _v9_count)) (fun (_v12_endpoint : Nat) => (@Eq
    Nat (pow _v1_base (add _v2_firstExponent (Nat.succ _v9_count))) (pow _v1_base _v12_endpoint))) rfl (Nat.succ (add
    _v2_firstExponent _v9_count)) (add_succ _v2_firstExponent _v9_count)) (mul (pow _v1_base _v2_firstExponent) (pow _v1_base
    (Nat.succ _v9_count))) (@Eq.ndrec Nat (mul (pow _v1_base (add _v2_firstExponent _v9_count)) _v1_base) (fun (_v13_endpoint :
    Nat) => (@Eq Nat (pow _v1_base (Nat.succ (add _v2_firstExponent _v9_count))) _v13_endpoint)) (pow_succ _v1_base (add
    _v2_firstExponent _v9_count)) (mul (pow _v1_base _v2_firstExponent) (pow _v1_base (Nat.succ _v9_count))) (@Eq.ndrec Nat (mul
    (mul (pow _v1_base _v2_firstExponent) (pow _v1_base _v9_count)) _v1_base) (fun (_v14_endpoint : Nat) => (@Eq Nat (mul (pow
    _v1_base (add _v2_firstExponent _v9_count)) _v1_base) _v14_endpoint)) (@Eq.ndrec Nat (pow _v1_base (add _v2_firstExponent
    _v9_count)) (fun (_v15_endpoint : Nat) => (@Eq Nat (mul (pow _v1_base (add _v2_firstExponent _v9_count)) _v1_base) (mul
    _v15_endpoint _v1_base))) rfl (mul (pow _v1_base _v2_firstExponent) (pow _v1_base _v9_count)) _v10_induction) (mul (pow
    _v1_base _v2_firstExponent) (pow _v1_base (Nat.succ _v9_count))) (@Eq.ndrec Nat (mul (pow _v1_base _v2_firstExponent) (mul
    (pow _v1_base _v9_count) _v1_base)) (fun (_v16_endpoint : Nat) => (@Eq Nat (mul (mul (pow _v1_base _v2_firstExponent) (pow
    _v1_base _v9_count)) _v1_base) _v16_endpoint)) (mul_assoc (pow _v1_base _v2_firstExponent) (pow _v1_base _v9_count) _v1_base)
    (mul (pow _v1_base _v2_firstExponent) (pow _v1_base (Nat.succ _v9_count))) (@Eq.ndrec Nat (mul (pow _v1_base _v9_count)
    _v1_base) (fun (_v17_endpoint : Nat) => (@Eq Nat (mul (pow _v1_base _v2_firstExponent) (mul (pow _v1_base _v9_count)
    _v1_base)) (mul (pow _v1_base _v2_firstExponent) _v17_endpoint))) rfl (pow _v1_base (Nat.succ _v9_count)) (@Eq.ndrec Nat (pow
    _v1_base (Nat.succ _v9_count)) (fun (_v18_endpoint : Nat) => (@Eq Nat _v18_endpoint (pow _v1_base (Nat.succ _v9_count)))) rfl
    (mul (pow _v1_base _v9_count) _v1_base) (pow_succ _v1_base _v9_count))))))))) _v3_secondExponent)

theorem mul_zero (_v1_n : Nat) : ((mul _v1_n Nat.zero) = Nat.zero) :=
  rfl

theorem finite_orbit_power_monotonicity (_v1_baseLower : Nat) (_v2_baseUpper : Nat) (_v3_cutoff : Nat) (_v4_baseBound : (NatLE
    _v1_baseLower _v2_baseUpper)) : (NatLE (pow _v1_baseLower _v3_cutoff) (pow _v2_baseUpper _v3_cutoff)) :=
  (@dttRec_Nat (fun (_v5_count : Nat) => (NatLE (pow _v1_baseLower _v5_count) (pow _v2_baseUpper _v5_count))) (natLE_refl
    (Nat.succ Nat.zero)) (fun (_v6_count : Nat) => (fun (_v7_induction : (NatLE (pow _v1_baseLower _v6_count) (pow _v2_baseUpper
    _v6_count))) => (@Eq.ndrec Nat (mul (pow _v2_baseUpper _v6_count) _v2_baseUpper) (fun (_v8_endpoint : Nat) => (NatLE (pow
    _v1_baseLower (Nat.succ _v6_count)) _v8_endpoint)) (@Eq.ndrec Nat (mul (pow _v1_baseLower _v6_count) _v1_baseLower) (fun
    (_v9_endpoint : Nat) => (NatLE _v9_endpoint (mul (pow _v2_baseUpper _v6_count) _v2_baseUpper))) (natMulMono (pow _v1_baseLower
    _v6_count) (pow _v2_baseUpper _v6_count) _v1_baseLower _v2_baseUpper _v7_induction _v4_baseBound) (pow _v1_baseLower (Nat.succ
    _v6_count)) (@Eq.ndrec Nat (pow _v1_baseLower (Nat.succ _v6_count)) (fun (_v10_endpoint : Nat) => (@Eq Nat _v10_endpoint (pow
    _v1_baseLower (Nat.succ _v6_count)))) rfl (mul (pow _v1_baseLower _v6_count) _v1_baseLower) (pow_succ _v1_baseLower
    _v6_count))) (pow _v2_baseUpper (Nat.succ _v6_count)) (@Eq.ndrec Nat (pow _v2_baseUpper (Nat.succ _v6_count)) (fun
    (_v11_endpoint : Nat) => (@Eq Nat _v11_endpoint (pow _v2_baseUpper (Nat.succ _v6_count)))) rfl (mul (pow _v2_baseUpper
    _v6_count) _v2_baseUpper) (pow_succ _v2_baseUpper _v6_count))))) _v3_cutoff)

theorem natMulAddRight (_v1_first : Nat) (_v2_second : Nat) (_v3_factor : Nat) : ((mul (add _v1_first _v2_second) _v3_factor) =
    (add (mul _v1_first _v3_factor) (mul _v2_second _v3_factor))) :=
  (@Eq.ndrec Nat (mul _v3_factor _v2_second) (fun (_v4_endpoint : Nat) => ((mul (add _v1_first _v2_second) _v3_factor) = (add (mul
    _v1_first _v3_factor) _v4_endpoint))) (@Eq.ndrec Nat (mul _v3_factor _v1_first) (fun (_v5_endpoint : Nat) => ((mul (add
    _v1_first _v2_second) _v3_factor) = (add _v5_endpoint (mul _v3_factor _v2_second)))) (@Eq.ndrec Nat (mul _v3_factor (add
    _v1_first _v2_second)) (fun (_v6_endpoint : Nat) => (@Eq Nat (mul (add _v1_first _v2_second) _v3_factor) _v6_endpoint))
    (mul_comm (add _v1_first _v2_second) _v3_factor) (add (mul _v3_factor _v1_first) (mul _v3_factor _v2_second)) (mul_add
    _v3_factor _v1_first _v2_second)) (mul _v1_first _v3_factor) (mul_comm _v3_factor _v1_first)) (mul _v2_second _v3_factor)
    (mul_comm _v3_factor _v2_second))

theorem finite_power_of_price_product (_v1_powerLeft : Nat) (_v2_powerRight : Nat) (_v3_exponent : Nat) : ((pow (mul _v1_powerLeft
    _v2_powerRight) _v3_exponent) = (mul (pow _v1_powerLeft _v3_exponent) (pow _v2_powerRight _v3_exponent))) :=
  (@dttRec_Nat (fun (_v4_count : Nat) => ((pow (mul _v1_powerLeft _v2_powerRight) _v4_count) = (mul (pow _v1_powerLeft _v4_count)
    (pow _v2_powerRight _v4_count)))) rfl (fun (_v5_count : Nat) => (fun (_v6_induction : ((pow (mul _v1_powerLeft _v2_powerRight)
    _v5_count) = (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)))) => (@Eq.ndrec Nat (mul (pow (mul
    _v1_powerLeft _v2_powerRight) _v5_count) (mul _v1_powerLeft _v2_powerRight)) (fun (_v7_endpoint : Nat) => (@Eq Nat (pow (mul
    _v1_powerLeft _v2_powerRight) (Nat.succ _v5_count)) _v7_endpoint)) (pow_succ (mul _v1_powerLeft _v2_powerRight) _v5_count)
    (mul (pow _v1_powerLeft (Nat.succ _v5_count)) (pow _v2_powerRight (Nat.succ _v5_count))) (@Eq.ndrec Nat (mul (mul (pow
    _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) (mul _v1_powerLeft _v2_powerRight)) (fun (_v8_endpoint : Nat) => (@Eq
    Nat (mul (pow (mul _v1_powerLeft _v2_powerRight) _v5_count) (mul _v1_powerLeft _v2_powerRight)) _v8_endpoint)) (@Eq.ndrec Nat
    (pow (mul _v1_powerLeft _v2_powerRight) _v5_count) (fun (_v9_endpoint : Nat) => (@Eq Nat (mul (pow (mul _v1_powerLeft
    _v2_powerRight) _v5_count) (mul _v1_powerLeft _v2_powerRight)) (mul _v9_endpoint (mul _v1_powerLeft _v2_powerRight)))) rfl
    (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) _v6_induction) (mul (pow _v1_powerLeft (Nat.succ
    _v5_count)) (pow _v2_powerRight (Nat.succ _v5_count))) (@Eq.ndrec Nat (mul (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft)
    (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (fun (_v10_endpoint : Nat) => (@Eq Nat (mul (mul (pow _v1_powerLeft
    _v5_count) (pow _v2_powerRight _v5_count)) (mul _v1_powerLeft _v2_powerRight)) _v10_endpoint)) (@Eq.ndrec Nat (mul (pow
    _v1_powerLeft _v5_count) (mul (pow _v2_powerRight _v5_count) (mul _v1_powerLeft _v2_powerRight))) (fun (_v11_endpoint : Nat)
    => (@Eq Nat (mul (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) (mul _v1_powerLeft _v2_powerRight))
    _v11_endpoint)) (@Eq.ndrec Nat (mul (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) (mul _v1_powerLeft
    _v2_powerRight)) (fun (_v12_endpoint : Nat) => (@Eq Nat (mul (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight
    _v5_count)) (mul _v1_powerLeft _v2_powerRight)) _v12_endpoint)) (@Eq.ndrec Nat (mul (pow _v1_powerLeft _v5_count) (pow
    _v2_powerRight _v5_count)) (fun (_v13_endpoint : Nat) => (@Eq Nat (mul (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight
    _v5_count)) (mul _v1_powerLeft _v2_powerRight)) (mul _v13_endpoint (mul _v1_powerLeft _v2_powerRight)))) rfl (mul (pow
    _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) (@Eq.ndrec Nat (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight
    _v5_count)) (fun (_v14_endpoint : Nat) => (@Eq Nat (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count))
    _v14_endpoint)) (@Eq.ndrec Nat (pow _v1_powerLeft _v5_count) (fun (_v15_endpoint : Nat) => (@Eq Nat (mul (pow _v1_powerLeft
    _v5_count) (pow _v2_powerRight _v5_count)) (mul _v15_endpoint (pow _v2_powerRight _v5_count)))) rfl (pow _v1_powerLeft
    _v5_count) rfl) (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) (@Eq.ndrec Nat (mul (pow _v1_powerLeft
    _v5_count) (pow _v2_powerRight _v5_count)) (fun (_v16_endpoint : Nat) => (@Eq Nat (mul (pow _v1_powerLeft _v5_count) (pow
    _v2_powerRight _v5_count)) _v16_endpoint)) (@Eq.ndrec Nat (pow _v2_powerRight _v5_count) (fun (_v17_endpoint : Nat) => (@Eq
    Nat (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) (mul (pow _v1_powerLeft _v5_count) _v17_endpoint))) rfl
    (pow _v2_powerRight _v5_count) rfl) (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) rfl))) (mul (pow
    _v1_powerLeft _v5_count) (mul (pow _v2_powerRight _v5_count) (mul _v1_powerLeft _v2_powerRight))) (@Eq.ndrec Nat (mul (mul
    (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) (mul _v1_powerLeft _v2_powerRight)) (fun (_v18_endpoint : Nat)
    => (@Eq Nat (mul (mul (pow _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) (mul _v1_powerLeft _v2_powerRight))
    _v18_endpoint)) (@Eq.ndrec Nat (mul _v1_powerLeft _v2_powerRight) (fun (_v19_endpoint : Nat) => (@Eq Nat (mul (mul (pow
    _v1_powerLeft _v5_count) (pow _v2_powerRight _v5_count)) (mul _v1_powerLeft _v2_powerRight)) (mul (mul (pow _v1_powerLeft
    _v5_count) (pow _v2_powerRight _v5_count)) _v19_endpoint))) rfl (mul _v1_powerLeft _v2_powerRight) (@Eq.ndrec Nat (mul
    _v1_powerLeft _v2_powerRight) (fun (_v20_endpoint : Nat) => (@Eq Nat (mul _v1_powerLeft _v2_powerRight) _v20_endpoint))
    (@Eq.ndrec Nat _v1_powerLeft (fun (_v21_endpoint : Nat) => (@Eq Nat (mul _v1_powerLeft _v2_powerRight) (mul _v21_endpoint
    _v2_powerRight))) rfl _v1_powerLeft rfl) (mul _v1_powerLeft _v2_powerRight) (@Eq.ndrec Nat (mul _v1_powerLeft _v2_powerRight)
    (fun (_v22_endpoint : Nat) => (@Eq Nat (mul _v1_powerLeft _v2_powerRight) _v22_endpoint)) (@Eq.ndrec Nat _v2_powerRight (fun
    (_v23_endpoint : Nat) => (@Eq Nat (mul _v1_powerLeft _v2_powerRight) (mul _v1_powerLeft _v23_endpoint))) rfl _v2_powerRight
    rfl) (mul _v1_powerLeft _v2_powerRight) rfl))) (mul (pow _v1_powerLeft _v5_count) (mul (pow _v2_powerRight _v5_count) (mul
    _v1_powerLeft _v2_powerRight))) (@Eq.ndrec Nat (mul (pow _v1_powerLeft _v5_count) (mul (pow _v2_powerRight _v5_count) (mul
    _v1_powerLeft _v2_powerRight))) (fun (_v24_endpoint : Nat) => (@Eq Nat (mul (mul (pow _v1_powerLeft _v5_count) (pow
    _v2_powerRight _v5_count)) (mul _v1_powerLeft _v2_powerRight)) _v24_endpoint)) (mul_assoc (pow _v1_powerLeft _v5_count) (pow
    _v2_powerRight _v5_count) (mul _v1_powerLeft _v2_powerRight)) (mul (pow _v1_powerLeft _v5_count) (mul (pow _v2_powerRight
    _v5_count) (mul _v1_powerLeft _v2_powerRight))) (@Eq.ndrec Nat (mul (pow _v2_powerRight _v5_count) (mul _v1_powerLeft
    _v2_powerRight)) (fun (_v25_endpoint : Nat) => (@Eq Nat (mul (pow _v1_powerLeft _v5_count) (mul (pow _v2_powerRight _v5_count)
    (mul _v1_powerLeft _v2_powerRight))) (mul (pow _v1_powerLeft _v5_count) _v25_endpoint))) rfl (mul (pow _v2_powerRight
    _v5_count) (mul _v1_powerLeft _v2_powerRight)) rfl)))) (mul (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow
    _v2_powerRight _v5_count) _v2_powerRight)) (@Eq.ndrec Nat (mul (pow _v1_powerLeft _v5_count) (mul _v1_powerLeft (mul (pow
    _v2_powerRight _v5_count) _v2_powerRight))) (fun (_v26_endpoint : Nat) => (@Eq Nat (mul (pow _v1_powerLeft _v5_count) (mul
    (pow _v2_powerRight _v5_count) (mul _v1_powerLeft _v2_powerRight))) _v26_endpoint)) (@Eq.ndrec Nat (mul (pow _v2_powerRight
    _v5_count) (mul _v1_powerLeft _v2_powerRight)) (fun (_v27_endpoint : Nat) => (@Eq Nat (mul (pow _v1_powerLeft _v5_count) (mul
    (pow _v2_powerRight _v5_count) (mul _v1_powerLeft _v2_powerRight))) (mul (pow _v1_powerLeft _v5_count) _v27_endpoint))) rfl
    (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (@Eq.ndrec Nat (mul (mul (pow _v2_powerRight
    _v5_count) _v1_powerLeft) _v2_powerRight) (fun (_v28_endpoint : Nat) => (@Eq Nat (mul (pow _v2_powerRight _v5_count) (mul
    _v1_powerLeft _v2_powerRight)) _v28_endpoint)) (@Eq.ndrec Nat (mul (mul (pow _v2_powerRight _v5_count) _v1_powerLeft)
    _v2_powerRight) (fun (_v29_endpoint : Nat) => (@Eq Nat _v29_endpoint (mul (mul (pow _v2_powerRight _v5_count) _v1_powerLeft)
    _v2_powerRight))) rfl (mul (pow _v2_powerRight _v5_count) (mul _v1_powerLeft _v2_powerRight)) (mul_assoc (pow _v2_powerRight
    _v5_count) _v1_powerLeft _v2_powerRight)) (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (@Eq.ndrec
    Nat (mul (mul _v1_powerLeft (pow _v2_powerRight _v5_count)) _v2_powerRight) (fun (_v30_endpoint : Nat) => (@Eq Nat (mul (mul
    (pow _v2_powerRight _v5_count) _v1_powerLeft) _v2_powerRight) _v30_endpoint)) (@Eq.ndrec Nat (mul (pow _v2_powerRight
    _v5_count) _v1_powerLeft) (fun (_v31_endpoint : Nat) => (@Eq Nat (mul (mul (pow _v2_powerRight _v5_count) _v1_powerLeft)
    _v2_powerRight) (mul _v31_endpoint _v2_powerRight))) rfl (mul _v1_powerLeft (pow _v2_powerRight _v5_count)) (mul_comm (pow
    _v2_powerRight _v5_count) _v1_powerLeft)) (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (mul_assoc
    _v1_powerLeft (pow _v2_powerRight _v5_count) _v2_powerRight)))) (mul (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul
    (pow _v2_powerRight _v5_count) _v2_powerRight)) (@Eq.ndrec Nat (mul (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul
    (pow _v2_powerRight _v5_count) _v2_powerRight)) (fun (_v32_endpoint : Nat) => (@Eq Nat _v32_endpoint (mul (mul (pow
    _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count) _v2_powerRight)))) rfl (mul (pow _v1_powerLeft
    _v5_count) (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight))) (@Eq.ndrec Nat (mul (mul (pow
    _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (fun (_v33_endpoint : Nat) =>
    (@Eq Nat (mul (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count) _v2_powerRight))
    _v33_endpoint)) (@Eq.ndrec Nat (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (fun (_v34_endpoint : Nat) => (@Eq Nat (mul
    (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (mul _v34_endpoint (mul
    (pow _v2_powerRight _v5_count) _v2_powerRight)))) rfl (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (@Eq.ndrec Nat (mul
    (pow _v1_powerLeft _v5_count) _v1_powerLeft) (fun (_v35_endpoint : Nat) => (@Eq Nat (mul (pow _v1_powerLeft _v5_count)
    _v1_powerLeft) _v35_endpoint)) (@Eq.ndrec Nat (pow _v1_powerLeft _v5_count) (fun (_v36_endpoint : Nat) => (@Eq Nat (mul (pow
    _v1_powerLeft _v5_count) _v1_powerLeft) (mul _v36_endpoint _v1_powerLeft))) rfl (pow _v1_powerLeft _v5_count) rfl) (mul (pow
    _v1_powerLeft _v5_count) _v1_powerLeft) (@Eq.ndrec Nat (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (fun (_v37_endpoint :
    Nat) => (@Eq Nat (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) _v37_endpoint)) (@Eq.ndrec Nat _v1_powerLeft (fun
    (_v38_endpoint : Nat) => (@Eq Nat (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v1_powerLeft _v5_count)
    _v38_endpoint))) rfl _v1_powerLeft rfl) (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) rfl))) (mul (pow _v1_powerLeft
    _v5_count) (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight))) (@Eq.ndrec Nat (mul (mul (pow
    _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (fun (_v39_endpoint : Nat) =>
    (@Eq Nat (mul (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count) _v2_powerRight))
    _v39_endpoint)) (@Eq.ndrec Nat (mul (pow _v2_powerRight _v5_count) _v2_powerRight) (fun (_v40_endpoint : Nat) => (@Eq Nat (mul
    (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (mul (mul (pow
    _v1_powerLeft _v5_count) _v1_powerLeft) _v40_endpoint))) rfl (mul (pow _v2_powerRight _v5_count) _v2_powerRight) (@Eq.ndrec
    Nat (mul (pow _v2_powerRight _v5_count) _v2_powerRight) (fun (_v41_endpoint : Nat) => (@Eq Nat (mul (pow _v2_powerRight
    _v5_count) _v2_powerRight) _v41_endpoint)) (@Eq.ndrec Nat (pow _v2_powerRight _v5_count) (fun (_v42_endpoint : Nat) => (@Eq
    Nat (mul (pow _v2_powerRight _v5_count) _v2_powerRight) (mul _v42_endpoint _v2_powerRight))) rfl (pow _v2_powerRight
    _v5_count) rfl) (mul (pow _v2_powerRight _v5_count) _v2_powerRight) (@Eq.ndrec Nat (mul (pow _v2_powerRight _v5_count)
    _v2_powerRight) (fun (_v43_endpoint : Nat) => (@Eq Nat (mul (pow _v2_powerRight _v5_count) _v2_powerRight) _v43_endpoint))
    (@Eq.ndrec Nat _v2_powerRight (fun (_v44_endpoint : Nat) => (@Eq Nat (mul (pow _v2_powerRight _v5_count) _v2_powerRight) (mul
    (pow _v2_powerRight _v5_count) _v44_endpoint))) rfl _v2_powerRight rfl) (mul (pow _v2_powerRight _v5_count) _v2_powerRight)
    rfl))) (mul (pow _v1_powerLeft _v5_count) (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight))) (@Eq.ndrec
    Nat (mul (pow _v1_powerLeft _v5_count) (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight))) (fun
    (_v45_endpoint : Nat) => (@Eq Nat (mul (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count)
    _v2_powerRight)) _v45_endpoint)) (mul_assoc (pow _v1_powerLeft _v5_count) _v1_powerLeft (mul (pow _v2_powerRight _v5_count)
    _v2_powerRight)) (mul (pow _v1_powerLeft _v5_count) (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight)))
    (@Eq.ndrec Nat (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (fun (_v46_endpoint : Nat) => (@Eq Nat
    (mul (pow _v1_powerLeft _v5_count) (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight))) (mul (pow
    _v1_powerLeft _v5_count) _v46_endpoint))) rfl (mul _v1_powerLeft (mul (pow _v2_powerRight _v5_count) _v2_powerRight))
    rfl))))))) (mul (pow _v1_powerLeft (Nat.succ _v5_count)) (pow _v2_powerRight (Nat.succ _v5_count))) (@Eq.ndrec Nat (mul (pow
    _v1_powerLeft (Nat.succ _v5_count)) (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (fun (_v47_endpoint : Nat) => (@Eq
    Nat (mul (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count) _v2_powerRight))
    _v47_endpoint)) (@Eq.ndrec Nat (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (fun (_v48_endpoint : Nat) => (@Eq Nat (mul
    (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (mul (pow _v2_powerRight _v5_count) _v2_powerRight)) (mul _v48_endpoint (mul
    (pow _v2_powerRight _v5_count) _v2_powerRight)))) rfl (pow _v1_powerLeft (Nat.succ _v5_count)) (@Eq.ndrec Nat (pow
    _v1_powerLeft (Nat.succ _v5_count)) (fun (_v49_endpoint : Nat) => (@Eq Nat _v49_endpoint (pow _v1_powerLeft (Nat.succ
    _v5_count)))) rfl (mul (pow _v1_powerLeft _v5_count) _v1_powerLeft) (pow_succ _v1_powerLeft _v5_count))) (mul (pow
    _v1_powerLeft (Nat.succ _v5_count)) (pow _v2_powerRight (Nat.succ _v5_count))) (@Eq.ndrec Nat (mul (pow _v2_powerRight
    _v5_count) _v2_powerRight) (fun (_v50_endpoint : Nat) => (@Eq Nat (mul (pow _v1_powerLeft (Nat.succ _v5_count)) (mul (pow
    _v2_powerRight _v5_count) _v2_powerRight)) (mul (pow _v1_powerLeft (Nat.succ _v5_count)) _v50_endpoint))) rfl (pow
    _v2_powerRight (Nat.succ _v5_count)) (@Eq.ndrec Nat (pow _v2_powerRight (Nat.succ _v5_count)) (fun (_v51_endpoint : Nat) =>
    (@Eq Nat _v51_endpoint (pow _v2_powerRight (Nat.succ _v5_count)))) rfl (mul (pow _v2_powerRight _v5_count) _v2_powerRight)
    (pow_succ _v2_powerRight _v5_count))))))))) _v3_exponent)

theorem sumNat_succ (_v1_length : Nat) (_v2_values : (Array Nat (Nat.succ _v1_length))) : ((sumNat (Nat.succ _v1_length)
    _v2_values) = (add (_v2_values (Fin.fzero _v1_length)) (sumNat _v1_length (fun (_v3_index : (Fin _v1_length)) => (_v2_values
    (Fin.fsucc _v1_length _v3_index)))))) :=
  (add_comm (sumNat _v1_length (fun (_v4_index : (Fin _v1_length)) => (_v2_values (Fin.fsucc _v1_length _v4_index)))) (_v2_values (Fin.fzero _v1_length)))

theorem dyadic_power_dominates_successor (_v1_searchBound : Nat) : (NatLE (Nat.succ _v1_searchBound) (pow (Nat.succ (Nat.succ Nat.zero)) _v1_searchBound)) :=
  (@dttRec_Nat (fun (_v2_count : Nat) => (NatLE (Nat.succ _v2_count) (pow (Nat.succ (Nat.succ Nat.zero)) _v2_count))) (natLE_refl
    (Nat.succ Nat.zero)) (fun (_v3_count : Nat) => (fun (_v4_induction : (NatLE (Nat.succ _v3_count) (pow (Nat.succ (Nat.succ
    Nat.zero)) _v3_count))) => (@Eq.ndrec Nat (add (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) (pow (Nat.succ (Nat.succ
    Nat.zero)) _v3_count)) (fun (_v5_endpoint : Nat) => (NatLE (Nat.succ (Nat.succ _v3_count)) _v5_endpoint)) (natAddMono
    (Nat.succ _v3_count) (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) (Nat.succ Nat.zero) (pow (Nat.succ (Nat.succ Nat.zero))
    _v3_count) _v4_induction (natLE_trans (Nat.succ Nat.zero) (Nat.succ _v3_count) (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count)
    (NatLE.succLE Nat.zero _v3_count (NatLE.zeroLE _v3_count)) _v4_induction)) (pow (Nat.succ (Nat.succ Nat.zero)) (Nat.succ
    _v3_count)) (@Eq.ndrec Nat (pow (Nat.succ (Nat.succ Nat.zero)) (Nat.succ _v3_count)) (fun (_v6_endpoint : Nat) => (@Eq Nat
    _v6_endpoint (pow (Nat.succ (Nat.succ Nat.zero)) (Nat.succ _v3_count)))) rfl (add (pow (Nat.succ (Nat.succ Nat.zero))
    _v3_count) (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count)) (@Eq.ndrec Nat (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count)
    (Nat.succ (Nat.succ Nat.zero))) (fun (_v7_endpoint : Nat) => (@Eq Nat (pow (Nat.succ (Nat.succ Nat.zero)) (Nat.succ
    _v3_count)) _v7_endpoint)) (pow_succ (Nat.succ (Nat.succ Nat.zero)) _v3_count) (add (pow (Nat.succ (Nat.succ Nat.zero))
    _v3_count) (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count)) (@Eq.ndrec Nat (add (mul (pow (Nat.succ (Nat.succ Nat.zero))
    _v3_count) (Nat.succ Nat.zero)) (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count)) (fun (_v8_endpoint : Nat) => (@Eq Nat (mul
    (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) (Nat.succ (Nat.succ Nat.zero))) _v8_endpoint)) (mul_succ (pow (Nat.succ
    (Nat.succ Nat.zero)) _v3_count) (Nat.succ Nat.zero)) (add (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) (pow (Nat.succ
    (Nat.succ Nat.zero)) _v3_count)) (@Eq.ndrec Nat (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) (Nat.succ Nat.zero)) (fun
    (_v9_endpoint : Nat) => (@Eq Nat (add (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) (Nat.succ Nat.zero)) (pow (Nat.succ
    (Nat.succ Nat.zero)) _v3_count)) (add _v9_endpoint (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count)))) rfl (pow (Nat.succ
    (Nat.succ Nat.zero)) _v3_count) (@Eq.ndrec Nat (add (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) Nat.zero) (pow
    (Nat.succ (Nat.succ Nat.zero)) _v3_count)) (fun (_v10_endpoint : Nat) => (@Eq Nat (mul (pow (Nat.succ (Nat.succ Nat.zero))
    _v3_count) (Nat.succ Nat.zero)) _v10_endpoint)) (mul_succ (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) Nat.zero) (pow
    (Nat.succ (Nat.succ Nat.zero)) _v3_count) (@Eq.ndrec Nat (add Nat.zero (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count)) (fun
    (_v11_endpoint : Nat) => (@Eq Nat (add (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) Nat.zero) (pow (Nat.succ (Nat.succ
    Nat.zero)) _v3_count)) _v11_endpoint)) (@Eq.ndrec Nat (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) Nat.zero) (fun
    (_v12_endpoint : Nat) => (@Eq Nat (add (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) Nat.zero) (pow (Nat.succ (Nat.succ
    Nat.zero)) _v3_count)) (add _v12_endpoint (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count)))) rfl Nat.zero (mul_zero (pow
    (Nat.succ (Nat.succ Nat.zero)) _v3_count))) (pow (Nat.succ (Nat.succ Nat.zero)) _v3_count) (zero_add (pow (Nat.succ (Nat.succ
    Nat.zero)) _v3_count))))))))))) _v1_searchBound)

theorem finite_dyadic_power_monotone_in_exponent (_v1_leftExponent : Nat) (_v2_rightExponent : Nat) (_v3_comparison : (NatLE
    _v1_leftExponent _v2_rightExponent)) : (NatLE (pow (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent) (pow (Nat.succ (Nat.succ
    Nat.zero)) _v2_rightExponent)) :=
  (Exists.elim (natLE_additiveGap _v1_leftExponent _v2_rightExponent _v3_comparison) (fun (_v4_exponentGap : Nat) => (fun
    (_v5_witnessEquation : ((add _v1_leftExponent _v4_exponentGap) = _v2_rightExponent)) => (@Eq.ndrec Nat (mul (pow (Nat.succ
    (Nat.succ Nat.zero)) _v1_leftExponent) (pow (Nat.succ (Nat.succ Nat.zero)) _v4_exponentGap)) (fun (_v6_endpoint : Nat) =>
    (NatLE (pow (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent) _v6_endpoint)) (@Eq.ndrec Nat (mul (pow (Nat.succ (Nat.succ
    Nat.zero)) _v1_leftExponent) (Nat.succ Nat.zero)) (fun (_v7_endpoint : Nat) => (NatLE _v7_endpoint (mul (pow (Nat.succ
    (Nat.succ Nat.zero)) _v1_leftExponent) (pow (Nat.succ (Nat.succ Nat.zero)) _v4_exponentGap)))) (natMulMono (pow (Nat.succ
    (Nat.succ Nat.zero)) _v1_leftExponent) (pow (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent) (Nat.succ Nat.zero) (pow
    (Nat.succ (Nat.succ Nat.zero)) _v4_exponentGap) (natLE_refl (pow (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent))
    (natLE_trans (Nat.succ Nat.zero) (Nat.succ _v4_exponentGap) (pow (Nat.succ (Nat.succ Nat.zero)) _v4_exponentGap) (NatLE.succLE
    Nat.zero _v4_exponentGap (NatLE.zeroLE _v4_exponentGap)) (dyadic_power_dominates_successor _v4_exponentGap))) (pow (Nat.succ
    (Nat.succ Nat.zero)) _v1_leftExponent) (@Eq.ndrec Nat (mul (Nat.succ Nat.zero) (pow (Nat.succ (Nat.succ Nat.zero))
    _v1_leftExponent)) (fun (_v8_endpoint : Nat) => (@Eq Nat (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent) (Nat.succ
    Nat.zero)) _v8_endpoint)) (mul_comm (pow (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent) (Nat.succ Nat.zero)) (pow (Nat.succ
    (Nat.succ Nat.zero)) _v1_leftExponent) (one_mul (pow (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent)))) (pow (Nat.succ
    (Nat.succ Nat.zero)) _v2_rightExponent) (@Eq.ndrec Nat (pow (Nat.succ (Nat.succ Nat.zero)) (add _v1_leftExponent
    _v4_exponentGap)) (fun (_v9_endpoint : Nat) => (@Eq Nat (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent) (pow
    (Nat.succ (Nat.succ Nat.zero)) _v4_exponentGap)) _v9_endpoint)) (@Eq.ndrec Nat (pow (Nat.succ (Nat.succ Nat.zero)) (add
    _v1_leftExponent _v4_exponentGap)) (fun (_v10_endpoint : Nat) => (@Eq Nat _v10_endpoint (pow (Nat.succ (Nat.succ Nat.zero))
    (add _v1_leftExponent _v4_exponentGap)))) rfl (mul (pow (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent) (pow (Nat.succ
    (Nat.succ Nat.zero)) _v4_exponentGap)) (finite_orbit_power_addition (Nat.succ (Nat.succ Nat.zero)) _v1_leftExponent
    _v4_exponentGap)) (pow (Nat.succ (Nat.succ Nat.zero)) _v2_rightExponent) (@Eq.ndrec Nat (add _v1_leftExponent _v4_exponentGap)
    (fun (_v11_endpoint : Nat) => (@Eq Nat (pow (Nat.succ (Nat.succ Nat.zero)) (add _v1_leftExponent _v4_exponentGap)) (pow
    (Nat.succ (Nat.succ Nat.zero)) _v11_endpoint))) rfl _v2_rightExponent _v5_witnessEquation))))))

abbrev FilteredIndices (_v1_length : Nat) (_v2_test : (Array Bool _v1_length)) : Type _ :=
  (PSigma (fun (_v3_count : Nat) => (PSigma (fun (_v4_decode : (Array (Fin _v1_length) _v3_count)) => (PSigma (fun (_v6_passes :
    (∀ (_v5_code : (Fin _v3_count)), ((_v2_test (_v4_decode _v5_code)) = true))) => (PSigma (fun (_v9_encode : (∀ (_v7_index :
    (Fin _v1_length)), (∀ (_v8_argument : ((_v2_test _v7_index) = true)), (Fin _v3_count)))) => (PProd (∀ (_v10_index : (Fin
    _v1_length)), (∀ (_v11_passes : ((_v2_test _v10_index) = true)), ((_v4_decode (_v9_encode _v10_index _v11_passes)) =
    _v10_index))) (∀ (_v12_code : (Fin _v3_count)), (∀ (_v13_passes : ((_v2_test (_v4_decode _v12_code)) = true)), ((_v9_encode
    (_v4_decode _v12_code) _v13_passes) = _v12_code))))))))))))

def filteredCount (_v1_length : Nat) (_v2_test : (Array Bool _v1_length)) (_v3_table : (FilteredIndices _v1_length _v2_test)) : Nat :=
  (PSigma.fst _v3_table)

def filteredEmpty (_v1_test : (Array Bool Nat.zero)) : (FilteredIndices Nat.zero _v1_test) :=
  (PSigma.mk Nat.zero (PSigma.mk (fun (_v2_impossible : (Fin Nat.zero)) => (finZeroElim (Fin Nat.zero) _v2_impossible)) (PSigma.mk
    (fun (_v3_impossible : (Fin Nat.zero)) => (finZeroElim ((_v1_test ((fun (_v4_impossible : (Fin Nat.zero)) => (finZeroElim (Fin
    Nat.zero) _v4_impossible)) _v3_impossible)) = true) _v3_impossible)) (PSigma.mk (fun (_v5_impossible : (Fin Nat.zero)) =>
    (finZeroElim (∀ (_v6_argument : ((_v1_test _v5_impossible) = true)), (Fin Nat.zero)) _v5_impossible)) (PProd.mk (fun
    (_v7_impossible : (Fin Nat.zero)) => (finZeroElim (∀ (_v8_passes : ((_v1_test _v7_impossible) = true)), (((fun (_v9_impossible
    : (Fin Nat.zero)) => (finZeroElim (Fin Nat.zero) _v9_impossible)) ((fun (_v10_impossible : (Fin Nat.zero)) => (finZeroElim (∀
    (_v11_argument : ((_v1_test _v10_impossible) = true)), (Fin Nat.zero)) _v10_impossible)) _v7_impossible _v8_passes)) =
    _v7_impossible)) _v7_impossible)) (fun (_v12_impossible : (Fin Nat.zero)) => (finZeroElim (∀ (_v14_passes : ((_v1_test ((fun
    (_v13_impossible : (Fin Nat.zero)) => (finZeroElim (Fin Nat.zero) _v13_impossible)) _v12_impossible)) = true)), (((fun
    (_v15_impossible : (Fin Nat.zero)) => (finZeroElim (∀ (_v16_argument : ((_v1_test _v15_impossible) = true)), (Fin Nat.zero))
    _v15_impossible)) ((fun (_v17_impossible : (Fin Nat.zero)) => (finZeroElim (Fin Nat.zero) _v17_impossible)) _v12_impossible)
    _v14_passes) = _v12_impossible)) _v12_impossible)))))))

def filteredAt (_v1_length : Nat) (_v2_test : (Array Bool _v1_length)) (_v3_table : (FilteredIndices _v1_length _v2_test)) :
    (Array (Fin _v1_length) (filteredCount _v1_length _v2_test _v3_table)) :=
  (PSigma.fst (PSigma.snd _v3_table))

theorem filteredAt_passes (_v1_length : Nat) (_v2_test : (Array Bool _v1_length)) (_v3_table : (FilteredIndices _v1_length
    _v2_test)) : (∀ (_v4_code : (Fin (filteredCount _v1_length _v2_test _v3_table))), ((_v2_test ((filteredAt _v1_length _v2_test
    _v3_table) _v4_code)) = true)) :=
  (PSigma.fst (PSigma.snd (PSigma.snd _v3_table)))

def filteredRank (_v1_length : Nat) (_v2_test : (Array Bool _v1_length)) (_v3_table : (FilteredIndices _v1_length _v2_test)) : (∀
    (_v4_index : (Fin _v1_length)), (∀ (_v5_argument : ((_v2_test _v4_index) = true)), (Fin (filteredCount _v1_length _v2_test
    _v3_table)))) :=
  (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v3_table))))

theorem filteredAt_rank (_v1_length : Nat) (_v2_test : (Array Bool _v1_length)) (_v3_table : (FilteredIndices _v1_length
    _v2_test)) : (∀ (_v4_index : (Fin _v1_length)), (∀ (_v5_passes : ((_v2_test _v4_index) = true)), (((filteredAt _v1_length
    _v2_test _v3_table) ((filteredRank _v1_length _v2_test _v3_table) _v4_index _v5_passes)) = _v4_index))) :=
  (PProd.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v3_table)))))

theorem filteredRank_at (_v1_length : Nat) (_v2_test : (Array Bool _v1_length)) (_v3_table : (FilteredIndices _v1_length
    _v2_test)) : (∀ (_v4_code : (Fin (filteredCount _v1_length _v2_test _v3_table))), (∀ (_v5_passes : ((_v2_test ((filteredAt
    _v1_length _v2_test _v3_table) _v4_code)) = true)), (((filteredRank _v1_length _v2_test _v3_table) ((filteredAt _v1_length
    _v2_test _v3_table) _v4_code) _v5_passes) = _v4_code))) :=
  (PProd.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v3_table)))))

def filteredKeepHead (_v1_length : Nat) (_v2_test : (Array Bool (Nat.succ _v1_length))) (_v3_headFlag : ((_v2_test (Fin.fzero
    _v1_length)) = true)) (_v5_tail : (FilteredIndices _v1_length (fun (_v4_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v4_index))))) : (FilteredIndices (Nat.succ _v1_length) _v2_test) :=
  (PSigma.mk (Nat.succ (filteredCount _v1_length (fun (_v6_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v6_index))) _v5_tail)) (PSigma.mk (dependentCons (filteredCount _v1_length (fun (_v7_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v7_index))) _v5_tail) (fun (_v9_index : (Fin (Nat.succ (filteredCount _v1_length (fun (_v8_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v8_index))) _v5_tail)))) => (Fin (Nat.succ _v1_length))) (Fin.fzero
    _v1_length) (fun (_v11_code : (Fin (filteredCount _v1_length (fun (_v10_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v10_index))) _v5_tail))) => (Fin.fsucc _v1_length ((filteredAt _v1_length (fun (_v12_index : (Fin _v1_length)) =>
    (_v2_test (Fin.fsucc _v1_length _v12_index))) _v5_tail) _v11_code)))) (PSigma.mk (dependentCons (filteredCount _v1_length (fun
    (_v13_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v13_index))) _v5_tail) (fun (_v15_index : (Fin (Nat.succ
    (filteredCount _v1_length (fun (_v14_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v14_index))) _v5_tail))))
    => ((_v2_test ((dependentCons (filteredCount _v1_length (fun (_v16_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v16_index))) _v5_tail) (fun (_v18_index : (Fin (Nat.succ (filteredCount _v1_length (fun (_v17_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v17_index))) _v5_tail)))) => (Fin (Nat.succ _v1_length))) (Fin.fzero
    _v1_length) (fun (_v20_code : (Fin (filteredCount _v1_length (fun (_v19_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v19_index))) _v5_tail))) => (Fin.fsucc _v1_length ((filteredAt _v1_length (fun (_v21_index : (Fin _v1_length)) =>
    (_v2_test (Fin.fsucc _v1_length _v21_index))) _v5_tail) _v20_code)))) _v15_index)) = true)) _v3_headFlag (filteredAt_passes
    _v1_length (fun (_v22_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v22_index))) _v5_tail)) (PSigma.mk
    (dependentCons _v1_length (fun (_v23_index : (Fin (Nat.succ _v1_length))) => (∀ (_v24_argument : ((_v2_test _v23_index) =
    true)), (Fin (Nat.succ (filteredCount _v1_length (fun (_v25_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v25_index))) _v5_tail))))) (fun (_v26_headPasses : ((_v2_test (Fin.fzero _v1_length)) = true)) => (Fin.fzero (filteredCount
    _v1_length (fun (_v27_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v27_index))) _v5_tail))) (fun (_v28_index
    : (Fin _v1_length)) => (fun (_v30_passes : (((fun (_v29_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v29_index))) _v28_index) = true)) => (Fin.fsucc (filteredCount _v1_length (fun (_v31_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v31_index))) _v5_tail) ((filteredRank _v1_length (fun (_v32_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v32_index))) _v5_tail) _v28_index _v30_passes))))) (PProd.mk (dependentCons _v1_length (fun (_v33_index
    : (Fin (Nat.succ _v1_length))) => (∀ (_v34_passes : ((_v2_test _v33_index) = true)), (((dependentCons (filteredCount
    _v1_length (fun (_v35_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v35_index))) _v5_tail) (fun (_v37_index :
    (Fin (Nat.succ (filteredCount _v1_length (fun (_v36_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v36_index)))
    _v5_tail)))) => (Fin (Nat.succ _v1_length))) (Fin.fzero _v1_length) (fun (_v39_code : (Fin (filteredCount _v1_length (fun
    (_v38_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v38_index))) _v5_tail))) => (Fin.fsucc _v1_length
    ((filteredAt _v1_length (fun (_v40_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v40_index))) _v5_tail)
    _v39_code)))) ((dependentCons _v1_length (fun (_v41_index : (Fin (Nat.succ _v1_length))) => (∀ (_v42_argument : ((_v2_test
    _v41_index) = true)), (Fin (Nat.succ (filteredCount _v1_length (fun (_v43_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v43_index))) _v5_tail))))) (fun (_v44_headPasses : ((_v2_test (Fin.fzero _v1_length)) = true)) => (Fin.fzero
    (filteredCount _v1_length (fun (_v45_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v45_index))) _v5_tail)))
    (fun (_v46_index : (Fin _v1_length)) => (fun (_v48_passes : (((fun (_v47_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v47_index))) _v46_index) = true)) => (Fin.fsucc (filteredCount _v1_length (fun (_v49_index : (Fin _v1_length)) =>
    (_v2_test (Fin.fsucc _v1_length _v49_index))) _v5_tail) ((filteredRank _v1_length (fun (_v50_index : (Fin _v1_length)) =>
    (_v2_test (Fin.fsucc _v1_length _v50_index))) _v5_tail) _v46_index _v48_passes))))) _v33_index _v34_passes)) = _v33_index)))
    (fun (_v51_headPasses : ((_v2_test (Fin.fzero _v1_length)) = true)) => rfl) (fun (_v52_index : (Fin _v1_length)) => (fun
    (_v54_passes : (((fun (_v53_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v53_index))) _v52_index) = true)) =>
    (@Eq.ndrec (Fin _v1_length) ((filteredAt _v1_length (fun (_v55_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v55_index))) _v5_tail) ((filteredRank _v1_length (fun (_v56_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v56_index))) _v5_tail) _v52_index _v54_passes)) (fun (_v57_result : (Fin _v1_length)) => ((Fin.fsucc _v1_length ((filteredAt
    _v1_length (fun (_v58_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v58_index))) _v5_tail) ((filteredRank
    _v1_length (fun (_v59_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v59_index))) _v5_tail) _v52_index
    _v54_passes))) = (Fin.fsucc _v1_length _v57_result))) rfl _v52_index ((filteredAt_rank _v1_length (fun (_v60_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v60_index))) _v5_tail) _v52_index _v54_passes))))) (dependentCons
    (filteredCount _v1_length (fun (_v61_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v61_index))) _v5_tail) (fun
    (_v63_index : (Fin (Nat.succ (filteredCount _v1_length (fun (_v62_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v62_index))) _v5_tail)))) => (∀ (_v70_passes : ((_v2_test ((dependentCons (filteredCount _v1_length (fun (_v64_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v64_index))) _v5_tail) (fun (_v66_index : (Fin (Nat.succ (filteredCount
    _v1_length (fun (_v65_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v65_index))) _v5_tail)))) => (Fin
    (Nat.succ _v1_length))) (Fin.fzero _v1_length) (fun (_v68_code : (Fin (filteredCount _v1_length (fun (_v67_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v67_index))) _v5_tail))) => (Fin.fsucc _v1_length ((filteredAt _v1_length
    (fun (_v69_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v69_index))) _v5_tail) _v68_code)))) _v63_index)) =
    true)), (((dependentCons _v1_length (fun (_v71_index : (Fin (Nat.succ _v1_length))) => (∀ (_v72_argument : ((_v2_test
    _v71_index) = true)), (Fin (Nat.succ (filteredCount _v1_length (fun (_v73_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v73_index))) _v5_tail))))) (fun (_v74_headPasses : ((_v2_test (Fin.fzero _v1_length)) = true)) => (Fin.fzero
    (filteredCount _v1_length (fun (_v75_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v75_index))) _v5_tail)))
    (fun (_v76_index : (Fin _v1_length)) => (fun (_v78_passes : (((fun (_v77_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v77_index))) _v76_index) = true)) => (Fin.fsucc (filteredCount _v1_length (fun (_v79_index : (Fin _v1_length)) =>
    (_v2_test (Fin.fsucc _v1_length _v79_index))) _v5_tail) ((filteredRank _v1_length (fun (_v80_index : (Fin _v1_length)) =>
    (_v2_test (Fin.fsucc _v1_length _v80_index))) _v5_tail) _v76_index _v78_passes))))) ((dependentCons (filteredCount _v1_length
    (fun (_v81_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v81_index))) _v5_tail) (fun (_v83_index : (Fin
    (Nat.succ (filteredCount _v1_length (fun (_v82_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v82_index)))
    _v5_tail)))) => (Fin (Nat.succ _v1_length))) (Fin.fzero _v1_length) (fun (_v85_code : (Fin (filteredCount _v1_length (fun
    (_v84_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v84_index))) _v5_tail))) => (Fin.fsucc _v1_length
    ((filteredAt _v1_length (fun (_v86_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v86_index))) _v5_tail)
    _v85_code)))) _v63_index) _v70_passes) = _v63_index))) (fun (_v87_headPasses : ((_v2_test (Fin.fzero _v1_length)) = true)) =>
    rfl) (fun (_v89_code : (Fin (filteredCount _v1_length (fun (_v88_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v88_index))) _v5_tail))) => (fun (_v92_passes : (((fun (_v90_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v90_index))) ((filteredAt _v1_length (fun (_v91_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v91_index)))
    _v5_tail) _v89_code)) = true)) => (@Eq.ndrec (Fin (filteredCount _v1_length (fun (_v93_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v93_index))) _v5_tail)) ((filteredRank _v1_length (fun (_v94_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v94_index))) _v5_tail) ((filteredAt _v1_length (fun (_v95_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v95_index))) _v5_tail) _v89_code) _v92_passes) (fun (_v97_result : (Fin (filteredCount _v1_length (fun
    (_v96_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v96_index))) _v5_tail))) => ((Fin.fsucc (filteredCount
    _v1_length (fun (_v98_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v98_index))) _v5_tail) ((filteredRank
    _v1_length (fun (_v99_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v99_index))) _v5_tail) ((filteredAt
    _v1_length (fun (_v100_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v100_index))) _v5_tail) _v89_code)
    _v92_passes)) = (Fin.fsucc (filteredCount _v1_length (fun (_v101_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v101_index))) _v5_tail) _v97_result))) rfl _v89_code ((filteredRank_at _v1_length (fun (_v102_index : (Fin _v1_length)) =>
    (_v2_test (Fin.fsucc _v1_length _v102_index))) _v5_tail) _v89_code _v92_passes))))))))))

def filteredSkipHead (_v1_length : Nat) (_v2_test : (Array Bool (Nat.succ _v1_length))) (_v3_headFlag : ((_v2_test (Fin.fzero
    _v1_length)) = false)) (_v5_tail : (FilteredIndices _v1_length (fun (_v4_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v4_index))))) : (FilteredIndices (Nat.succ _v1_length) _v2_test) :=
  (PSigma.mk (filteredCount _v1_length (fun (_v6_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v6_index)))
    _v5_tail) (PSigma.mk (fun (_v8_code : (Fin (filteredCount _v1_length (fun (_v7_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v7_index))) _v5_tail))) => (Fin.fsucc _v1_length ((filteredAt _v1_length (fun (_v9_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v9_index))) _v5_tail) _v8_code))) (PSigma.mk (filteredAt_passes _v1_length
    (fun (_v10_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v10_index))) _v5_tail) (PSigma.mk (dependentCons
    _v1_length (fun (_v11_index : (Fin (Nat.succ _v1_length))) => (∀ (_v12_argument : ((_v2_test _v11_index) = true)), (Fin
    (filteredCount _v1_length (fun (_v13_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v13_index))) _v5_tail))))
    (fun (_v14_headPasses : ((_v2_test (Fin.fzero _v1_length)) = true)) => (@False.elim (Fin (filteredCount _v1_length (fun
    (_v15_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v15_index))) _v5_tail)) (filteredFalse_ne_true (@Eq.ndrec
    Bool (_v2_test (Fin.fzero _v1_length)) (fun (_v16_result : Bool) => (@Eq Bool false _v16_result)) (@Eq.ndrec Bool (_v2_test
    (Fin.fzero _v1_length)) (fun (_v17_result : Bool) => (@Eq Bool _v17_result (_v2_test (Fin.fzero _v1_length)))) rfl false
    _v3_headFlag) true _v14_headPasses)))) (fun (_v18_index : (Fin _v1_length)) => (fun (_v20_passes : (((fun (_v19_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v19_index))) _v18_index) = true)) => ((filteredRank _v1_length (fun
    (_v21_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v21_index))) _v5_tail) _v18_index _v20_passes))))
    (PProd.mk (dependentCons _v1_length (fun (_v22_index : (Fin (Nat.succ _v1_length))) => (∀ (_v23_passes : ((_v2_test
    _v22_index) = true)), (((fun (_v25_code : (Fin (filteredCount _v1_length (fun (_v24_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v24_index))) _v5_tail))) => (Fin.fsucc _v1_length ((filteredAt _v1_length (fun (_v26_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v26_index))) _v5_tail) _v25_code))) ((dependentCons _v1_length (fun
    (_v27_index : (Fin (Nat.succ _v1_length))) => (∀ (_v28_argument : ((_v2_test _v27_index) = true)), (Fin (filteredCount
    _v1_length (fun (_v29_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v29_index))) _v5_tail)))) (fun
    (_v30_headPasses : ((_v2_test (Fin.fzero _v1_length)) = true)) => (@False.elim (Fin (filteredCount _v1_length (fun (_v31_index
    : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v31_index))) _v5_tail)) (filteredFalse_ne_true (@Eq.ndrec Bool
    (_v2_test (Fin.fzero _v1_length)) (fun (_v32_result : Bool) => (@Eq Bool false _v32_result)) (@Eq.ndrec Bool (_v2_test
    (Fin.fzero _v1_length)) (fun (_v33_result : Bool) => (@Eq Bool _v33_result (_v2_test (Fin.fzero _v1_length)))) rfl false
    _v3_headFlag) true _v30_headPasses)))) (fun (_v34_index : (Fin _v1_length)) => (fun (_v36_passes : (((fun (_v35_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v35_index))) _v34_index) = true)) => ((filteredRank _v1_length (fun
    (_v37_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v37_index))) _v5_tail) _v34_index _v36_passes))))
    _v22_index _v23_passes)) = _v22_index))) (fun (_v38_headPasses : ((_v2_test (Fin.fzero _v1_length)) = true)) => (@False.elim
    (((fun (_v40_code : (Fin (filteredCount _v1_length (fun (_v39_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length
    _v39_index))) _v5_tail))) => (Fin.fsucc _v1_length ((filteredAt _v1_length (fun (_v41_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v41_index))) _v5_tail) _v40_code))) ((dependentCons _v1_length (fun (_v42_index : (Fin (Nat.succ
    _v1_length))) => (∀ (_v43_argument : ((_v2_test _v42_index) = true)), (Fin (filteredCount _v1_length (fun (_v44_index : (Fin
    _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v44_index))) _v5_tail)))) (fun (_v45_headPasses : ((_v2_test (Fin.fzero
    _v1_length)) = true)) => (@False.elim (Fin (filteredCount _v1_length (fun (_v46_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v46_index))) _v5_tail)) (filteredFalse_ne_true (@Eq.ndrec Bool (_v2_test (Fin.fzero _v1_length)) (fun
    (_v47_result : Bool) => (@Eq Bool false _v47_result)) (@Eq.ndrec Bool (_v2_test (Fin.fzero _v1_length)) (fun (_v48_result :
    Bool) => (@Eq Bool _v48_result (_v2_test (Fin.fzero _v1_length)))) rfl false _v3_headFlag) true _v45_headPasses)))) (fun
    (_v49_index : (Fin _v1_length)) => (fun (_v51_passes : (((fun (_v50_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v50_index))) _v49_index) = true)) => ((filteredRank _v1_length (fun (_v52_index : (Fin _v1_length)) => (_v2_test
    (Fin.fsucc _v1_length _v52_index))) _v5_tail) _v49_index _v51_passes)))) (Fin.fzero _v1_length) _v38_headPasses)) = (Fin.fzero
    _v1_length)) (filteredFalse_ne_true (@Eq.ndrec Bool (_v2_test (Fin.fzero _v1_length)) (fun (_v53_result : Bool) => (@Eq Bool
    false _v53_result)) (@Eq.ndrec Bool (_v2_test (Fin.fzero _v1_length)) (fun (_v54_result : Bool) => (@Eq Bool _v54_result
    (_v2_test (Fin.fzero _v1_length)))) rfl false _v3_headFlag) true _v38_headPasses)))) (fun (_v55_index : (Fin _v1_length)) =>
    (fun (_v57_passes : (((fun (_v56_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v56_index))) _v55_index) =
    true)) => (@Eq.ndrec (Fin _v1_length) ((filteredAt _v1_length (fun (_v58_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v58_index))) _v5_tail) ((filteredRank _v1_length (fun (_v59_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc
    _v1_length _v59_index))) _v5_tail) _v55_index _v57_passes)) (fun (_v60_result : (Fin _v1_length)) => ((Fin.fsucc _v1_length
    ((filteredAt _v1_length (fun (_v61_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v61_index))) _v5_tail)
    ((filteredRank _v1_length (fun (_v62_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v62_index))) _v5_tail)
    _v55_index _v57_passes))) = (Fin.fsucc _v1_length _v60_result))) rfl _v55_index ((filteredAt_rank _v1_length (fun (_v63_index
    : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v63_index))) _v5_tail) _v55_index _v57_passes))))) (filteredRank_at
    _v1_length (fun (_v64_index : (Fin _v1_length)) => (_v2_test (Fin.fsucc _v1_length _v64_index))) _v5_tail))))))

def finiteFilter (_v1_length : Nat) (_v2_test : (Array Bool _v1_length)) : (FilteredIndices _v1_length _v2_test) :=
  ((@dttRec_Nat (fun (_v3_index : Nat) => (∀ (_v4_test : (Array Bool _v3_index)), (FilteredIndices _v3_index _v4_test))) (fun
    (_v5_test : (Array Bool Nat.zero)) => (filteredEmpty _v5_test)) (fun (_v6_previous : Nat) => (fun (_v8_induction : (∀
    (_v7_test : (Array Bool _v6_previous)), (FilteredIndices _v6_previous _v7_test))) => (fun (_v9_test : (Array Bool (Nat.succ
    _v6_previous))) => ((@Bool.rec (fun (_v10_flag : Bool) => (∀ (_v11_argument : ((_v9_test (Fin.fzero _v6_previous)) =
    _v10_flag)), (FilteredIndices (Nat.succ _v6_previous) _v9_test))) (fun (_v12_headFlag : ((_v9_test (Fin.fzero _v6_previous)) =
    false)) => (filteredSkipHead _v6_previous _v9_test _v12_headFlag (_v8_induction (fun (_v13_index : (Fin _v6_previous)) =>
    (_v9_test (Fin.fsucc _v6_previous _v13_index)))))) (fun (_v14_headFlag : ((_v9_test (Fin.fzero _v6_previous)) = true)) =>
    (filteredKeepHead _v6_previous _v9_test _v14_headFlag (_v8_induction (fun (_v15_index : (Fin _v6_previous)) => (_v9_test
    (Fin.fsucc _v6_previous _v15_index)))))) (_v9_test (Fin.fzero _v6_previous))) rfl)))) _v1_length) _v2_test)

theorem sumNat_zero (_v1_values : (Array Nat Nat.zero)) : ((sumNat Nat.zero _v1_values) = Nat.zero) :=
  rfl

abbrev SearchResult (_v1_A : Type) (_v3_test : (∀ (_v2_argument : _v1_A), Bool)) : Type _ :=
  (PSum (PSigma (fun (_v4_witness : _v1_A) => ((_v3_test _v4_witness) = true))) ((∀ (_v5_value : _v1_A), ((_v3_test _v5_value) = false)) : Prop))

def findIndex (_v1_bound : Nat) (_v3_test : (∀ (_v2_argument : (Fin _v1_bound)), Bool)) : (SearchResult (Fin _v1_bound) _v3_test) :=
  ((@dttRec_Nat (fun (_v4_bound : Nat) => (∀ (_v6_test : (∀ (_v5_index : (Fin _v4_bound)), Bool)), (SearchResult (Fin _v4_bound)
    _v6_test))) (fun (_v8_test : (∀ (_v7_index : (Fin Nat.zero)), Bool)) => (@PSum.inr (PSigma (fun (_v9_witness : (Fin Nat.zero))
    => ((_v8_test _v9_witness) = true))) ((∀ (_v10_value : (Fin Nat.zero)), ((_v8_test _v10_value) = false)) : Prop) (fun
    (_v11_impossible : (Fin Nat.zero)) => (finZeroElim ((_v8_test _v11_impossible) = false) _v11_impossible)))) (fun
    (_v12_previousBound : Nat) => (fun (_v15_induction : (∀ (_v14_test : (∀ (_v13_index : (Fin _v12_previousBound)), Bool)),
    (SearchResult (Fin _v12_previousBound) _v14_test))) => (fun (_v17_test : (∀ (_v16_index : (Fin (Nat.succ
    _v12_previousBound))), Bool)) => ((@Bool.rec (fun (_v18_decision : Bool) => (∀ (_v19_atZero : ((_v17_test (Fin.fzero
    _v12_previousBound)) = _v18_decision)), (SearchResult (Fin (Nat.succ _v12_previousBound)) _v17_test))) (fun (_v20_atZero :
    ((_v17_test (Fin.fzero _v12_previousBound)) = false)) => (PSum.casesOn (_v15_induction (fun (_v21_tailIndex : (Fin
    _v12_previousBound)) => (_v17_test (Fin.fsucc _v12_previousBound _v21_tailIndex)))) (fun (_v24_found : (PSigma (fun
    (_v22_witness : (Fin _v12_previousBound)) => (((fun (_v23_tailIndex : (Fin _v12_previousBound)) => (_v17_test (Fin.fsucc
    _v12_previousBound _v23_tailIndex))) _v22_witness) = true)))) => (@PSum.inl (PSigma (fun (_v25_witness : (Fin (Nat.succ
    _v12_previousBound))) => ((_v17_test _v25_witness) = true))) ((∀ (_v26_value : (Fin (Nat.succ _v12_previousBound))),
    ((_v17_test _v26_value) = false)) : Prop) (PSigma.mk (Fin.fsucc _v12_previousBound (PSigma.fst _v24_found)) (PSigma.snd
    _v24_found)))) (fun (_v29_absent : ((∀ (_v27_value : (Fin _v12_previousBound)), (((fun (_v28_tailIndex : (Fin
    _v12_previousBound)) => (_v17_test (Fin.fsucc _v12_previousBound _v28_tailIndex))) _v27_value) = false)) : Prop)) =>
    (@PSum.inr (PSigma (fun (_v30_witness : (Fin (Nat.succ _v12_previousBound))) => ((_v17_test _v30_witness) = true))) ((∀
    (_v31_value : (Fin (Nat.succ _v12_previousBound))), ((_v17_test _v31_value) = false)) : Prop) (fun (_v32_index : (Fin
    (Nat.succ _v12_previousBound))) => (xmlSumElim% ((fun (_v33_zeroEquality : ((Fin.fzero _v12_previousBound) = _v32_index)) =>
    (@Eq.ndrec (Fin (Nat.succ _v12_previousBound)) (Fin.fzero _v12_previousBound) (fun (_v34_replacement : (Fin (Nat.succ
    _v12_previousBound))) => ((_v17_test _v34_replacement) = false)) _v20_atZero _v32_index _v33_zeroEquality))) ((fun
    (_v36_successorView : (PSigma (fun (_v35_previousIndex : (Fin _v12_previousBound)) => ((Fin.fsucc _v12_previousBound
    _v35_previousIndex) = _v32_index)))) => (@Eq.ndrec (Fin (Nat.succ _v12_previousBound)) (Fin.fsucc _v12_previousBound
    (PSigma.fst _v36_successorView)) (fun (_v37_replacement : (Fin (Nat.succ _v12_previousBound))) => ((_v17_test
    _v37_replacement) = false)) (_v29_absent (PSigma.fst _v36_successorView)) _v32_index (PSigma.snd _v36_successorView))))
    ((finSuccessorView _v12_previousBound _v32_index)))))))) (fun (_v38_atZero : ((_v17_test (Fin.fzero _v12_previousBound)) =
    true)) => (@PSum.inl (PSigma (fun (_v39_witness : (Fin (Nat.succ _v12_previousBound))) => ((_v17_test _v39_witness) = true)))
    ((∀ (_v40_value : (Fin (Nat.succ _v12_previousBound))), ((_v17_test _v40_value) = false)) : Prop) (PSigma.mk (Fin.fzero
    _v12_previousBound) _v38_atZero))) (_v17_test (Fin.fzero _v12_previousBound))) rfl)))) _v1_bound) _v3_test)

theorem nat_positive_left_scale_reflects_order (_v1_multiplier : Nat) (_v2_lower : Nat) (_v3_upper : Nat) (_v4_positiveMultiplier
    : (NatLE (Nat.succ Nat.zero) _v1_multiplier)) (_v5_cancelledOrder : (NatLE (mul _v1_multiplier _v2_lower) (mul _v1_multiplier
    _v3_upper))) : (NatLE _v2_lower _v3_upper) :=
  (Or.elim (natCompareLT _v3_upper _v2_lower) (fun (_v6_first : (NatLT _v3_upper _v2_lower)) => (@False.elim (NatLE _v2_lower
    _v3_upper) (nat_strict_self_order_impossible (mul _v1_multiplier _v3_upper) (natLE_trans (Nat.succ (mul _v1_multiplier
    _v3_upper)) (mul _v1_multiplier (Nat.succ _v3_upper)) (mul _v1_multiplier _v3_upper) (@Eq.ndrec Nat (add (mul _v1_multiplier
    _v3_upper) _v1_multiplier) (fun (_v7_endpoint : Nat) => (NatLE (Nat.succ (mul _v1_multiplier _v3_upper)) _v7_endpoint))
    (natAddMono (mul _v1_multiplier _v3_upper) (mul _v1_multiplier _v3_upper) (Nat.succ Nat.zero) _v1_multiplier (natLE_refl (mul
    _v1_multiplier _v3_upper)) _v4_positiveMultiplier) (mul _v1_multiplier (Nat.succ _v3_upper)) (@Eq.ndrec Nat (mul
    _v1_multiplier (Nat.succ _v3_upper)) (fun (_v8_endpoint : Nat) => (@Eq Nat _v8_endpoint (mul _v1_multiplier (Nat.succ
    _v3_upper)))) rfl (add (mul _v1_multiplier _v3_upper) _v1_multiplier) (mul_succ _v1_multiplier _v3_upper))) (natLE_trans (mul
    _v1_multiplier (Nat.succ _v3_upper)) (mul _v1_multiplier _v2_lower) (mul _v1_multiplier _v3_upper) (natMulMono _v1_multiplier
    _v1_multiplier (Nat.succ _v3_upper) _v2_lower (natLE_refl _v1_multiplier) _v6_first) _v5_cancelledOrder))))) (fun (_v9_second
    : (NatLE _v2_lower _v3_upper)) => _v9_second))

theorem add_shuffle (_v1_a : Nat) (_v2_b : Nat) : ((add (add _v1_a _v1_a) (add _v2_b _v2_b)) = (add (add _v1_a _v2_b) (add _v1_a _v2_b))) :=
  (@Eq.ndrec Nat (add (add (add _v1_a _v2_b) _v1_a) _v2_b) (fun (_v3_replacement : Nat) => (@Eq Nat (add (add _v1_a _v1_a) (add
    _v2_b _v2_b)) _v3_replacement)) (@Eq.ndrec Nat (add (add _v1_a (add _v2_b _v1_a)) _v2_b) (fun (_v4_replacement : Nat) => (@Eq
    Nat (add (add _v1_a _v1_a) (add _v2_b _v2_b)) _v4_replacement)) (@Eq.ndrec Nat (add (add _v1_a (add _v1_a _v2_b)) _v2_b) (fun
    (_v5_replacement : Nat) => (@Eq Nat (add (add _v1_a _v1_a) (add _v2_b _v2_b)) _v5_replacement)) (@Eq.ndrec Nat (add _v1_a (add
    (add _v1_a _v2_b) _v2_b)) (fun (_v6_replacement : Nat) => (@Eq Nat (add (add _v1_a _v1_a) (add _v2_b _v2_b)) _v6_replacement))
    (@Eq.ndrec Nat (add _v1_a (add _v1_a (add _v2_b _v2_b))) (fun (_v7_replacement : Nat) => (@Eq Nat (add (add _v1_a _v1_a) (add
    _v2_b _v2_b)) _v7_replacement)) (add_assoc _v1_a _v1_a (add _v2_b _v2_b)) (add _v1_a (add (add _v1_a _v2_b) _v2_b)) (@Eq.ndrec
    Nat (add _v1_a (add _v2_b _v2_b)) (fun (_v8_replacement : Nat) => (@Eq Nat (add _v1_a (add _v1_a (add _v2_b _v2_b))) (add
    _v1_a _v8_replacement))) rfl (add (add _v1_a _v2_b) _v2_b) (@Eq.ndrec Nat (add (add _v1_a _v2_b) _v2_b) (fun (_v9_replacement
    : Nat) => (@Eq Nat _v9_replacement (add (add _v1_a _v2_b) _v2_b))) rfl (add _v1_a (add _v2_b _v2_b)) (add_assoc _v1_a _v2_b
    _v2_b)))) (add (add _v1_a (add _v1_a _v2_b)) _v2_b) (@Eq.ndrec Nat (add (add _v1_a (add _v1_a _v2_b)) _v2_b) (fun
    (_v10_replacement : Nat) => (@Eq Nat _v10_replacement (add (add _v1_a (add _v1_a _v2_b)) _v2_b))) rfl (add _v1_a (add (add
    _v1_a _v2_b) _v2_b)) (add_assoc _v1_a (add _v1_a _v2_b) _v2_b))) (add (add _v1_a (add _v2_b _v1_a)) _v2_b) (@Eq.ndrec Nat (add
    _v1_a (add _v1_a _v2_b)) (fun (_v11_replacement : Nat) => (@Eq Nat (add (add _v1_a (add _v1_a _v2_b)) _v2_b) (add
    _v11_replacement _v2_b))) rfl (add _v1_a (add _v2_b _v1_a)) (@Eq.ndrec Nat (add _v1_a _v2_b) (fun (_v12_replacement : Nat) =>
    (@Eq Nat (add _v1_a (add _v1_a _v2_b)) (add _v1_a _v12_replacement))) rfl (add _v2_b _v1_a) (add_comm _v1_a _v2_b)))) (add
    (add (add _v1_a _v2_b) _v1_a) _v2_b) (@Eq.ndrec Nat (add _v1_a (add _v2_b _v1_a)) (fun (_v13_replacement : Nat) => (@Eq Nat
    (add (add _v1_a (add _v2_b _v1_a)) _v2_b) (add _v13_replacement _v2_b))) rfl (add (add _v1_a _v2_b) _v1_a) (@Eq.ndrec Nat (add
    (add _v1_a _v2_b) _v1_a) (fun (_v14_replacement : Nat) => (@Eq Nat _v14_replacement (add (add _v1_a _v2_b) _v1_a))) rfl (add
    _v1_a (add _v2_b _v1_a)) (add_assoc _v1_a _v2_b _v1_a)))) (add (add _v1_a _v2_b) (add _v1_a _v2_b)) (add_assoc (add _v1_a
    _v2_b) _v1_a _v2_b))

theorem double_mul (_v1_a : Nat) (_v2_b : Nat) : ((mul (add _v1_a _v1_a) _v2_b) = (add (mul _v1_a _v2_b) (mul _v1_a _v2_b))) :=
  (@dttRec_Nat (fun (_v3_value : Nat) => ((mul (add _v1_a _v1_a) _v3_value) = (add (mul _v1_a _v3_value) (mul _v1_a _v3_value))))
    rfl (fun (_v4_previous : Nat) => (fun (_v5_induction : ((mul (add _v1_a _v1_a) _v4_previous) = (add (mul _v1_a _v4_previous)
    (mul _v1_a _v4_previous)))) => (@Eq.ndrec Nat (add (add (mul _v1_a _v4_previous) (mul _v1_a _v4_previous)) (add _v1_a _v1_a))
    (fun (_v6_replacement : Nat) => (@Eq Nat (add (mul (add _v1_a _v1_a) _v4_previous) (add _v1_a _v1_a)) _v6_replacement))
    (@Eq.ndrec Nat (mul (add _v1_a _v1_a) _v4_previous) (fun (_v7_replacement : Nat) => (@Eq Nat (add (mul (add _v1_a _v1_a)
    _v4_previous) (add _v1_a _v1_a)) (add _v7_replacement (add _v1_a _v1_a)))) rfl (add (mul _v1_a _v4_previous) (mul _v1_a
    _v4_previous)) _v5_induction) (add (add (mul _v1_a _v4_previous) _v1_a) (add (mul _v1_a _v4_previous) _v1_a)) (add_shuffle
    (mul _v1_a _v4_previous) _v1_a)))) _v2_b)

end rdpc.MatrixMultiplicationExponent.FiniteData

end

namespace rdpc.MatrixMultiplicationExponent.FiniteData

private theorem naturalAdd (a b : Nat) : add a b = a+b := by
  induction b with
  | zero => rfl
  | succ b ih => exact congrArg Nat.succ ih

private theorem naturalMul (a b : Nat) : mul a b = a*b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    change add (mul a b) a = _
    rw [naturalAdd, ih, Nat.mul_succ]

private theorem naturalPow (a b : Nat) : pow a b = a^b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    change mul (pow a b) a = _
    rw [naturalMul, ih, Nat.pow_succ]

@[csimp] public theorem compileAdd : @add = _root_.Nat.add := funext fun a => funext (naturalAdd a)
@[csimp] public theorem compileMul : @mul = _root_.Nat.mul := funext fun a => funext (naturalMul a)
@[csimp] public theorem compilePow : @pow = _root_.Nat.pow := funext fun a => funext (naturalPow a)

universe u
public def bookNativeNaturalTailFoldFrom {motive : Nat → Sort u}
    (step : (k : Nat) → motive k → motive (k+1)) (bound : Nat) :
    (remaining done : Nat) → remaining + done = bound → motive done → motive bound
  | 0, done, total, acc => ((Nat.zero_add done).symm.trans total) ▸ acc
  | remaining + 1, done, total, acc =>
    bookNativeNaturalTailFoldFrom step bound remaining (done+1)
      ((Nat.succ_add remaining done).symm.trans total) (step done acc)
termination_by structural remaining _ _ _ => remaining

public def bookNativeNaturalTailFold (motive : Nat → Sort u) (zero : motive 0)
    (step : (k : Nat) → motive k → motive (k+1)) (bound : Nat) : motive bound :=
  bookNativeNaturalTailFoldFrom step bound bound 0 rfl zero

private theorem bookNativeNaturalTailFoldFrom_spec {motive : Nat → Sort u} (zero : motive 0)
    (step : (k : Nat) → motive k → motive (k+1)) (bound remaining done : Nat)
    (total : remaining+done=bound) :
    bookNativeNaturalTailFoldFrom step bound remaining done total (Nat.rec zero step done) =
      Nat.rec zero step bound := by
  induction remaining generalizing done with
  | zero =>
    have move (b : Nat) (h : done = b) :
        (h ▸ Nat.rec zero step done : motive b) = Nat.rec zero step b := by
      cases h
      rfl
    exact move bound ((Nat.zero_add done).symm.trans total)
  | succ r ih =>
    change bookNativeNaturalTailFoldFrom step bound r (done+1)
      ((Nat.succ_add r done).symm.trans total) (Nat.rec zero step (done+1)) = Nat.rec zero step bound
    exact ih (done+1) _

public theorem bookNativeNaturalTailFold_spec (motive : Nat → Sort u) (zero : motive 0)
    (step : (k : Nat) → motive k → motive (k+1)) (bound : Nat) :
    bookNativeNaturalTailFold motive zero step bound = Nat.rec zero step bound := by
  exact bookNativeNaturalTailFoldFrom_spec zero step bound bound 0 rfl


@[csimp] public theorem compileBookNatRecWithConstantStack :
    @dttRec_Nat = @bookNativeNaturalTailFold := by
  funext motive zero step n
  exact (bookNativeNaturalTailFold_spec motive zero step n).symm

-- Dimension queries need only the cardinality of a product. Share the
-- two index maps and construct them on the first coordinate lookup.
public def deferredProduct (a b : Nat) :
    Equiv (Fin (mul a b)) (Σ' _ : Fin a, Fin b) :=
  let maps := Thunk.mk fun _ => finProductEquiv a b
  ⟨fun i => maps.get.1 i, fun j => maps.get.2.1 j, maps.get.2.2⟩

@[csimp] public theorem compileProductEquiv :
    @finProductEquiv = deferredProduct := rfl

public theorem nativeOrder (a b : Nat) : NatLE a b ↔ a ≤ b := by
  constructor
  · intro h
    induction h with
    | zeroLE n => exact Nat.zero_le n
    | succLE _ _ _ ih => exact Nat.succ_le_succ ih
  · induction a generalizing b with
    | zero => exact fun _ => .zeroLE b
    | succ a ih =>
      cases b with
      | zero => exact fun h => False.elim (Nat.not_succ_le_zero a h)
      | succ b => exact fun h => .succLE a b (ih b (Nat.le_of_succ_le_succ h))

public def compareNative (a b : Nat) : PSum (NatLE a b) (NatLT b a) :=
  if h : a ≤ b then .inl ((nativeOrder a b).mpr h)
  else .inr ((nativeOrder (b+1) a).mpr (Nat.lt_of_not_le h))

@[csimp] public theorem compileWindowCompare : @powerWindowCompare = compareNative := by
  funext a b
  unfold compareNative
  cases powerWindowCompare a b with
  | inl h => rw [dite_eq_left ((nativeOrder a b).mp h)]
  | inr h => rw [dite_eq_right (Nat.not_le_of_lt ((nativeOrder (b+1) a).mp h))]

public def nativeFiniteIndexByDegree :
    (bound degree : Nat) → NatLT degree bound → Fin bound
  | 0, degree, inside =>
    False.elim (Nat.not_lt_zero degree ((nativeOrder (degree+1) 0).mp inside))
  | bound+1, 0, _ => Fin.fzero bound
  | bound+1, degree+1, inside => Fin.fsucc bound
      (nativeFiniteIndexByDegree bound degree (natLE_succ_inv (degree+1) bound inside))
termination_by structural _ degree _ => degree

private theorem nativeFiniteIndexByDegree_agrees (bound degree : Nat) (inside : NatLT degree bound) :
    nativeFiniteIndexByDegree bound degree inside = finiteIndexFromStrictBound bound degree inside := by
  induction degree generalizing bound with
  | zero =>
    cases bound with
    | zero => exact False.elim (Nat.not_lt_zero 0 ((nativeOrder 1 0).mp inside))
    | succ b => rfl
  | succ i ih =>
    cases bound with
    | zero => exact False.elim (Nat.not_lt_zero (i+1) ((nativeOrder (i+2) 0).mp inside))
    | succ b =>
      exact congrArg (Fin.fsucc b) (ih b (natLE_succ_inv (i+1) b inside))

@[csimp] public theorem compileBoundedIndexByDegree :
    @finiteIndexFromStrictBound = @nativeFiniteIndexByDegree := by
  funext bound degree inside
  exact (nativeFiniteIndexByDegree_agrees bound degree inside).symm

end rdpc.MatrixMultiplicationExponent.FiniteData
