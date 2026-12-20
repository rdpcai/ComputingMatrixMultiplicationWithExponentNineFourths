import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

local macro_rules
  | `(inductive $typeName:ident ($_lower:ident : $_lowerType:term) : ($_upper:ident : $_upperType:term) → Prop where
      | $reflName:ident : $_reflType:term
      | $stepName:ident ($_previousUpper:ident : $_upperNat:term) ($_previous:ident : $_previousType:term) : $_stepType:term) =>
    if typeName.getId == `LE && reflName.getId == `refl && stepName.getId == `step then
      let refl := Lean.mkIdentFrom reflName (typeName.getId ++ reflName.getId)
      let step := Lean.mkIdentFrom stepName (typeName.getId ++ stepName.getId)
      let recursor := Lean.mkIdentFrom typeName (typeName.getId ++ `rec)
      `(abbrev $typeName := _root_.Nat.le
        @[match_pattern] abbrev $refl := @_root_.Nat.le.refl
        @[match_pattern] abbrev $step {a : _root_.Nat} (b : _root_.Nat) (h : a ≤ b) :=
          @_root_.Nat.le.step a b h
        noncomputable abbrev $recursor (a : _root_.Nat)
            (motive : (b : _root_.Nat) → a ≤ b → Prop)
            (base : motive a (_root_.Nat.le.refl))
            (next : (b : _root_.Nat) → (h : a ≤ b) → motive b h →
              motive (_root_.Nat.succ b) (_root_.Nat.le.step h))
            (b : _root_.Nat) (h : a ≤ b) : motive b h :=
          @_root_.Nat.le.rec a motive base (fun {b} h ih => next b h ih) b h)
    else Lean.Macro.throwUnsupported

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.Application.NaturalOrder

inductive LE (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (_v2_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) → Prop where
  | refl : ((LE _v1_lower) _v1_lower)
  | step (_v3_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_previous : ((LE _v1_lower) _v3_upper)) : ((LE
    _v1_lower) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_upper))

theorem raiseBoth (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_bound : (LE _v1_lower _v2_upper)) : (LE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lower) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_upper)) :=
  (@LE.rec _v1_lower (fun (_v4_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_earlier : (LE _v1_lower _v4_upper))
    => (show Prop from (LE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_upper)))) (@LE.refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lower)) (fun (_v6_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_earlier : (LE _v1_lower _v6_upper)) => (fun (_v8_raised : (LE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lower) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_upper))) => ((@LE.step (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_upper) _v8_raised)))) _v2_upper _v3_bound)

theorem zeroLE (_v1_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (LE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_upper) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (show Prop from (LE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_upper))) (@LE.refl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v3_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v4_earlier : (LE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_upper)) => ((@LE.step
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_upper _v4_earlier))) _v1_upper)

theorem fromBookLE (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_bound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower
    _v2_upper)) : (LE _v1_lower _v2_upper) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.rec (fun (_v4_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_lower _v5_upper)) => (show Prop from (LE _v4_lower _v5_upper))) (fun
    (_v7_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (zeroLE _v7_upper)) (fun (_v8_lower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v10_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_lower _v9_upper)) => (fun (_v11_translated : (LE
    _v8_lower _v9_upper)) => (raiseBoth _v8_lower _v9_upper _v11_translated))))) _v1_lower _v2_upper _v3_bound)

theorem weakenBook (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_bound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower
    _v2_upper)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_upper)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.rec (fun (_v4_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_lower _v5_upper)) => (show Prop from
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_lower (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_upper)))) (fun (_v7_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_upper)))
    (fun (_v8_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v8_lower _v9_upper)) => (fun (_v11_weakened : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_lower
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_upper))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v8_lower (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_upper) _v11_weakened))))) _v1_lower _v2_upper _v3_bound)

theorem toBookLE (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_bound : (LE _v1_lower _v2_upper)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v2_upper) :=
  (@LE.rec _v1_lower (fun (_v4_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_earlier : (LE _v1_lower _v4_upper))
    => (show Prop from (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v4_upper)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_lower) (fun (_v6_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_earlier : (LE _v1_lower _v6_upper)) => (fun (_v8_weakened :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v6_upper)) => (weakenBook _v1_lower _v6_upper _v8_weakened))))
    _v2_upper _v3_bound)

end rdpc.MatrixMultiplicationExponent.Application.NaturalOrder

end
