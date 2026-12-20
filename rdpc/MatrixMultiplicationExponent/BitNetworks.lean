import rdpc.Support

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.BitNetworks

theorem bool_false_ne_true (_v1_equality : (false = true)) : False :=
  (@Eq.ndrec Bool false (fun (_v2_replacement : Bool) => (XMLPrimitives.ifThenElse _v2_replacement False True)) True.intro true _v1_equality)

theorem bool_if_true_intro (_v1_condition : Bool) (_v2_thenValue : Bool) (_v3_conditionTrue : (_v1_condition = true))
    (_v4_thenTrue : (_v2_thenValue = true)) : ((XMLPrimitives.ifThenElse _v1_condition _v2_thenValue false) = true) :=
  (show ((XMLPrimitives.ifThenElse _v1_condition _v2_thenValue false) = true) from (match _v1_condition with
| true => _v4_thenTrue
| false => (@False.elim (false = true) (bool_false_ne_true _v3_conditionTrue))))

theorem bool_if_true_parts (_v1_condition : Bool) (_v2_thenValue : Bool) (_v3_certificate : ((XMLPrimitives.ifThenElse
    _v1_condition _v2_thenValue false) = true)) : (And (_v1_condition = true) (_v2_thenValue = true)) :=
  (show (And (_v1_condition = true) (_v2_thenValue = true)) from (match _v1_condition with
| true => (And.intro rfl _v3_certificate)
| false => (@False.elim (And (false = true) (_v2_thenValue = true)) (bool_false_ne_true _v3_certificate))))

theorem bool_true_iff_eq (_v1_left : Bool) (_v2_right : Bool) (_v3_forward : (((_v1_left = true) → (_v2_right = true)) : Prop))
    (_v4_reverse : (((_v2_right = true) → (_v1_left = true)) : Prop)) : (_v1_left = _v2_right) :=
  (show (_v1_left = _v2_right) from (match _v1_left with
| true => ((@Bool.rec (fun (_v5_right : Bool) => (((((true = true) → (_v5_right = true)) : Prop) → (((((_v5_right = true) → (true
    = true)) : Prop) → (true = _v5_right)) : Prop)) : Prop)) (fun (_v6_forward : (((true = true) → (false = true)) : Prop)) =>
    (fun (_v7_reverse : (((false = true) → (true = true)) : Prop)) => (@False.elim (true = false) (bool_false_ne_true (_v6_forward
    rfl))))) (fun (_v8_forward : (((true = true) → (true = true)) : Prop)) => (fun (_v9_reverse : (((true = true) → (true = true))
    : Prop)) => rfl)) _v2_right) _v3_forward _v4_reverse)
| false => ((@Bool.rec (fun (_v10_right : Bool) => (((((false = true) → (_v10_right = true)) : Prop) → (((((_v10_right = true) →
    (false = true)) : Prop) → (false = _v10_right)) : Prop)) : Prop)) (fun (_v11_forward : (((false = true) → (false = true)) :
    Prop)) => (fun (_v12_reverse : (((false = true) → (false = true)) : Prop)) => rfl)) (fun (_v13_forward : (((false = true) →
    (true = true)) : Prop)) => (fun (_v14_reverse : (((true = true) → (false = true)) : Prop)) => (@False.elim (false = true)
    (bool_false_ne_true (_v14_reverse rfl))))) _v2_right) _v3_forward _v4_reverse)))

end rdpc.MatrixMultiplicationExponent.BitNetworks

end
