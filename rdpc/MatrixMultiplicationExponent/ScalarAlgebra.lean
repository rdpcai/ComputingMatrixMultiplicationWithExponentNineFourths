import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ScalarAlgebra

abbrev RingLaws (_v1_F : Type) (_v2_zero : _v1_F) (_v3_one : _v1_F) (_v6_add : (∀ (_v4_arg1 : _v1_F), (∀ (_v5_arg2 : _v1_F),
    _v1_F))) (_v8_neg : (∀ (_v7_arg1 : _v1_F), _v1_F)) (_v11_mul : (∀ (_v9_arg1 : _v1_F), (∀ (_v10_arg2 : _v1_F), _v1_F))) : Prop
    :=
  (And ((∀ (_v12_x : _v1_F), ((∀ (_v13_y : _v1_F), ((∀ (_v14_z : _v1_F), ((_v6_add (_v6_add _v12_x _v13_y) _v14_z) = (_v6_add
    _v12_x (_v6_add _v13_y _v14_z)))) : Prop)) : Prop)) : Prop) (And ((∀ (_v15_x : _v1_F), ((∀ (_v16_y : _v1_F), ((_v6_add _v15_x
    _v16_y) = (_v6_add _v16_y _v15_x))) : Prop)) : Prop) (And ((∀ (_v17_x : _v1_F), ((_v6_add _v2_zero _v17_x) = _v17_x)) : Prop)
    (And ((∀ (_v18_x : _v1_F), ((_v6_add (_v8_neg _v18_x) _v18_x) = _v2_zero)) : Prop) (And ((∀ (_v19_x : _v1_F), ((∀ (_v20_y :
    _v1_F), ((∀ (_v21_z : _v1_F), ((_v11_mul (_v11_mul _v19_x _v20_y) _v21_z) = (_v11_mul _v19_x (_v11_mul _v20_y _v21_z)))) :
    Prop)) : Prop)) : Prop) (And ((∀ (_v22_x : _v1_F), ((∀ (_v23_y : _v1_F), ((_v11_mul _v22_x _v23_y) = (_v11_mul _v23_y
    _v22_x))) : Prop)) : Prop) (And ((∀ (_v24_x : _v1_F), ((_v11_mul _v3_one _v24_x) = _v24_x)) : Prop) ((∀ (_v25_x : _v1_F), ((∀
    (_v26_y : _v1_F), ((∀ (_v27_z : _v1_F), ((_v11_mul _v25_x (_v6_add _v26_y _v27_z)) = (_v6_add (_v11_mul _v25_x _v26_y)
    (_v11_mul _v25_x _v27_z)))) : Prop)) : Prop)) : Prop))))))))

abbrev CommRing (_v1_F : Type) : Type _ :=
  (PSigma (fun (_v2_zero : _v1_F) => (PSigma (fun (_v3_one : _v1_F) => (PSigma (fun (_v6_add : (∀ (_v4_arg1 : _v1_F), (∀ (_v5_arg2
    : _v1_F), _v1_F))) => (PSigma (fun (_v8_neg : (∀ (_v7_arg1 : _v1_F), _v1_F)) => (PSigma (fun (_v11_mul : (∀ (_v9_arg1 :
    _v1_F), (∀ (_v10_arg2 : _v1_F), _v1_F))) => (RingLaws _v1_F _v2_zero _v3_one _v6_add _v8_neg _v11_mul)))))))))))

def one (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) : _v1_F :=
  (PSigma.fst (PSigma.snd _v2_ring))

def zero (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) : _v1_F :=
  (PSigma.fst _v2_ring)

def add (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) : _v1_F :=
  ((PSigma.fst (PSigma.snd (PSigma.snd _v2_ring))) _v3_x _v4_y)

def sum (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) : _v1_F :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v6_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_length)), _v1_F)) (fun (_v7_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (zero
    _v1_F _v2_ring)) (fun (_v8_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_induction : (∀
    (_v9_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_previous)), _v1_F)) => (fun (_v11_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_previous))) => (add _v1_F _v2_ring (_v11_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v8_previous))
    (_v10_induction (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_previous)) => (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_previous _v12_index)))))))) _v3_n) _v4_values)

def mul (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) : _v1_F :=
  ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v2_ring))))) _v3_x _v4_y)

theorem sum_congr (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) (_v7_pointwise : ((∀ (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), ((_v4_left _v6_index) = (_v5_right _v6_index))) : Prop)) : ((sum
    _v1_F _v2_ring _v3_n _v4_left) = (sum _v1_F _v2_ring _v3_n _v5_right)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v9_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_length)), ((∀ (_v10_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_length)), ((∀ (_v12_pointwise : ((∀ (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_length)), ((_v9_left _v11_index) = (_v10_right _v11_index))) : Prop)),
    ((sum _v1_F _v2_ring _v8_length _v9_left) = (sum _v1_F _v2_ring _v8_length _v10_right))) : Prop)) : Prop)) : Prop)) (fun
    (_v13_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (fun (_v14_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v16_pointwise : ((∀ (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v13_left
    _v15_index) = (_v14_right _v15_index))) : Prop)) => rfl))) (fun (_v17_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v22_induction : ((∀ (_v18_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v17_previous)), ((∀ (_v19_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v17_previous)), ((∀ (_v21_pointwise : ((∀ (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)), ((_v18_left _v20_index) = (_v19_right _v20_index))) :
    Prop)), ((sum _v1_F _v2_ring _v17_previous _v18_left) = (sum _v1_F _v2_ring _v17_previous _v19_right))) : Prop)) : Prop)) :
    Prop)) => (fun (_v23_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previous))) => (fun (_v24_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previous))) => (fun (_v26_pointwise : ((∀ (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previous))), ((_v23_left _v25_index) = (_v24_right _v25_index))) :
    Prop)) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (_v24_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previous)) (sum _v1_F _v2_ring _v17_previous (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v17_previous)) => (_v23_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v27_index))))) (fun
    (_v28_replacement : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (sum _v1_F _v2_ring _v17_previous (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v29_index))))) _v28_replacement)) (@Eq.ndrec _v1_F
    (_v23_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (fun (_v30_replacement : _v1_F) => (@Eq
    _v1_F (add _v1_F _v2_ring (_v23_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (sum _v1_F
    _v2_ring _v17_previous (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v31_index))))) (add _v1_F _v2_ring _v30_replacement
    (sum _v1_F _v2_ring _v17_previous (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) =>
    (_v23_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v32_index))))))) rfl (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (_v26_pointwise
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous))) (add _v1_F _v2_ring (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (sum _v1_F _v2_ring _v17_previous (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v33_index))))) (@Eq.ndrec _v1_F (sum _v1_F _v2_ring
    _v17_previous (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v34_index)))) (fun (_v35_replacement : _v1_F) => (@Eq
    _v1_F (add _v1_F _v2_ring (_v24_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (sum _v1_F
    _v2_ring _v17_previous (fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v36_index))))) (add _v1_F _v2_ring (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) _v35_replacement))) rfl (sum _v1_F _v2_ring
    _v17_previous (fun (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v37_index)))) (_v22_induction (fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v38_index))) (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v39_index))) (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v26_pointwise
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v40_index))))))))))) _v3_n) _v4_left _v5_right
    _v7_pointwise)

def neg (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : _v1_F :=
  ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v2_ring)))) _v3_x)

theorem ring_laws (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) : (RingLaws _v1_F (zero _v1_F _v2_ring) (one _v1_F _v2_ring) (add
    _v1_F _v2_ring) (neg _v1_F _v2_ring) (mul _v1_F _v2_ring)) :=
  (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v2_ring)))))

theorem zero_add (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((add _v1_F _v2_ring (zero _v1_F _v2_ring) _v3_x) = _v3_x) :=
  ((And.left (And.right (And.right (ring_laws _v1_F _v2_ring)))) _v3_x)

theorem sum_const_zero (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((sum _v1_F _v2_ring _v3_n (fun (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (zero _v1_F
    _v2_ring))) = (zero _v1_F _v2_ring)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((sum _v1_F _v2_ring _v5_length (fun (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)) => (zero
    _v1_F _v2_ring))) = (zero _v1_F _v2_ring))) rfl (fun (_v7_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v9_induction : ((sum _v1_F _v2_ring _v7_previous (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_previous)) => (zero _v1_F _v2_ring))) = (zero _v1_F _v2_ring))) => (@Eq.ndrec _v1_F (sum _v1_F _v2_ring _v7_previous (fun
    (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_previous)) => (zero _v1_F _v2_ring))) (fun
    (_v11_replacement : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (zero _v1_F _v2_ring) (sum _v1_F _v2_ring _v7_previous (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_previous)) => (zero _v1_F _v2_ring)))) _v11_replacement))
    (zero_add _v1_F _v2_ring (sum _v1_F _v2_ring _v7_previous (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_previous)) => (zero _v1_F _v2_ring)))) (zero _v1_F _v2_ring) _v9_induction))) _v3_n)

theorem add_assoc (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) (_v5_z : _v1_F) : ((add _v1_F
    _v2_ring (add _v1_F _v2_ring _v3_x _v4_y) _v5_z) = (add _v1_F _v2_ring _v3_x (add _v1_F _v2_ring _v4_y _v5_z))) :=
  ((And.left (ring_laws _v1_F _v2_ring)) _v3_x _v4_y _v5_z)

theorem add_comm (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) : ((add _v1_F _v2_ring _v3_x _v4_y) = (add _v1_F _v2_ring _v4_y _v3_x)) :=
  ((And.left (And.right (ring_laws _v1_F _v2_ring))) _v3_x _v4_y)

theorem add_left_comm (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) (_v5_z : _v1_F) : ((add _v1_F
    _v2_ring _v3_x (add _v1_F _v2_ring _v4_y _v5_z)) = (add _v1_F _v2_ring _v4_y (add _v1_F _v2_ring _v3_x _v5_z))) :=
  (@Eq.ndrec _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring _v3_x _v4_y) _v5_z) (fun (_v6_endpoint : _v1_F) => (@Eq _v1_F (add
    _v1_F _v2_ring _v3_x (add _v1_F _v2_ring _v4_y _v5_z)) _v6_endpoint)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring
    _v3_x _v4_y) _v5_z) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F _v7_endpoint (add _v1_F _v2_ring (add _v1_F _v2_ring _v3_x
    _v4_y) _v5_z))) rfl (add _v1_F _v2_ring _v3_x (add _v1_F _v2_ring _v4_y _v5_z)) (add_assoc _v1_F _v2_ring _v3_x _v4_y _v5_z))
    (add _v1_F _v2_ring _v4_y (add _v1_F _v2_ring _v3_x _v5_z)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring _v4_y
    _v3_x) _v5_z) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring _v3_x _v4_y) _v5_z)
    _v8_endpoint)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring _v3_x _v4_y) (fun (_v9_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring
    (add _v1_F _v2_ring _v3_x _v4_y) _v5_z) (add _v1_F _v2_ring _v9_endpoint _v5_z))) rfl (add _v1_F _v2_ring _v4_y _v3_x)
    (add_comm _v1_F _v2_ring _v3_x _v4_y)) (add _v1_F _v2_ring _v4_y (add _v1_F _v2_ring _v3_x _v5_z)) (add_assoc _v1_F _v2_ring
    _v4_y _v3_x _v5_z)))

theorem add_zero (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((add _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) = _v3_x) :=
  (@Eq.ndrec _v1_F (add _v1_F _v2_ring (zero _v1_F _v2_ring) _v3_x) (fun (_v4_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring
    _v3_x (zero _v1_F _v2_ring)) _v4_endpoint)) (add_comm _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) _v3_x (zero_add _v1_F
    _v2_ring _v3_x))

theorem sum_finSumSplit (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_leftValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_left)) (_v6_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_right)) : ((sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v4_right) (fun (_v7_sumIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v4_right))) =>
    (xmlSumElim% (_v5_leftValues) (_v6_rightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v4_right
    _v7_sumIndex))))) = (add _v1_F _v2_ring (sum _v1_F _v2_ring _v3_left _v5_leftValues) (sum _v1_F _v2_ring _v4_right
    _v6_rightValues))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v9_rightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_bound)), ((sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v8_bound) (fun (_v10_sumIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v8_bound))) =>
    (xmlSumElim% (_v5_leftValues) (_v9_rightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v8_bound
    _v10_sumIndex))))) = (add _v1_F _v2_ring (sum _v1_F _v2_ring _v3_left _v5_leftValues) (sum _v1_F _v2_ring _v8_bound
    _v9_rightValues)))) : Prop)) (fun (_v11_emptyRightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (sum _v1_F _v2_ring _v3_left
    _v5_leftValues) (zero _v1_F _v2_ring)) (fun (_v12_reversed : _v1_F) => (@Eq _v1_F _v12_reversed (add _v1_F _v2_ring (sum _v1_F
    _v2_ring _v3_left _v5_leftValues) (zero _v1_F _v2_ring)))) rfl (sum _v1_F _v2_ring _v3_left _v5_leftValues) (add_zero _v1_F
    _v2_ring (sum _v1_F _v2_ring _v3_left _v5_leftValues)))) (fun (_v13_previousRight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v16_induction : ((∀ (_v14_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v13_previousRight)), ((sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun (_v15_sumIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left
    _v13_previousRight))) => (xmlSumElim% (_v5_leftValues) (_v14_rightValues)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v13_previousRight _v15_sumIndex))))) = (add _v1_F
    _v2_ring (sum _v1_F _v2_ring _v3_left _v5_leftValues) (sum _v1_F _v2_ring _v13_previousRight _v14_rightValues)))) : Prop)) =>
    (fun (_v17_successorRightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousRight))) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring
    (_v17_successorRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousRight)) (sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun (_v18_sumIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left
    _v13_previousRight))) => (xmlSumElim% (_v5_leftValues) ((fun (_v19_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v19_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v13_previousRight _v18_sumIndex)))))) (fun
    (_v20_transferred : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousRight)) (sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun (_v21_sumTailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left
    _v13_previousRight))) => ((fun (_v22_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight)))) => (xmlSumElim% (_v5_leftValues) (_v17_successorRightValues)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight) _v22_sumIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) _v21_sumTailIndex))))) _v20_transferred))
    (@Eq.ndrec _v1_F (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun
    (_v23_sumTailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_left _v13_previousRight))) => ((fun (_v24_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight)))) => (xmlSumElim% (_v5_leftValues) (_v17_successorRightValues)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight) _v24_sumIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) _v23_sumTailIndex)))) (fun (_v25_transported :
    _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (_v17_successorRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v13_previousRight)) (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun
    (_v26_sumTailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_left _v13_previousRight))) => ((fun (_v27_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight)))) => (xmlSumElim% (_v5_leftValues) (_v17_successorRightValues)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight) _v27_sumIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) _v26_sumTailIndex))))) (add _v1_F _v2_ring
    (_v17_successorRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousRight)) _v25_transported)))
    rfl (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun (_v28_sumIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left
    _v13_previousRight))) => (xmlSumElim% (_v5_leftValues) ((fun (_v29_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v29_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v13_previousRight _v28_sumIndex))))) (sum_congr _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun (_v30_sumTailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left
    _v13_previousRight))) => ((fun (_v31_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight)))) => (xmlSumElim% (_v5_leftValues) (_v17_successorRightValues)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight) _v31_sumIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) _v30_sumTailIndex))) (fun (_v32_sumIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left
    _v13_previousRight))) => (xmlSumElim% (_v5_leftValues) ((fun (_v33_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v33_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v13_previousRight _v32_sumIndex)))) (fun
    (_v34_pointwiseIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_left _v13_previousRight))) => (xmlSumRec% ((fun (_v37_choice : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v13_previousRight)))) => ((xmlSumElim% (_v5_leftValues) (_v17_successorRightValues) ((xmlSumElim% ((fun (_v38_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_left)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight))) (_v38_leftIndex)))) ((fun (_v39_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v13_previousRight)) => (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousRight))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v39_rightIndex)))))
    (_v37_choice)))) = (xmlSumElim% (_v5_leftValues) ((fun (_v40_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v13_previousRight)) => (_v17_successorRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight
    _v40_tailIndex)))) (_v37_choice))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v13_previousRight
    _v34_pointwiseIndex)) ((fun (_v35_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => rfl)) ((fun
    (_v36_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => rfl)))))) (add _v1_F _v2_ring
    (sum _v1_F _v2_ring _v3_left _v5_leftValues) (add _v1_F _v2_ring (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousRight)) (sum _v1_F _v2_ring _v13_previousRight (fun
    (_v41_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v41_tailIndex)))))) (@Eq.ndrec _v1_F (add _v1_F
    _v2_ring (_v17_successorRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousRight)) (add _v1_F
    _v2_ring (sum _v1_F _v2_ring _v3_left _v5_leftValues) (sum _v1_F _v2_ring _v13_previousRight (fun (_v42_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v42_tailIndex)))))) (fun (_v43_transferred :
    _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (_v17_successorRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v13_previousRight)) (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun
    (_v44_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left
    _v13_previousRight))) => (xmlSumElim% (_v5_leftValues) ((fun (_v45_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v45_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v13_previousRight _v44_sumIndex)))))) _v43_transferred))
    (@Eq.ndrec _v1_F (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun
    (_v46_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left
    _v13_previousRight))) => (xmlSumElim% (_v5_leftValues) ((fun (_v47_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v47_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v13_previousRight _v46_sumIndex))))) (fun
    (_v48_transported : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousRight)) (sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left _v13_previousRight) (fun (_v49_sumIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_left
    _v13_previousRight))) => (xmlSumElim% (_v5_leftValues) ((fun (_v50_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v50_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_left _v13_previousRight _v49_sumIndex)))))) (add _v1_F _v2_ring
    (_v17_successorRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousRight)) _v48_transported)))
    rfl (add _v1_F _v2_ring (sum _v1_F _v2_ring _v3_left _v5_leftValues) (sum _v1_F _v2_ring _v13_previousRight (fun
    (_v51_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v51_tailIndex))))) (_v16_induction (fun
    (_v52_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v52_tailIndex))))) (add _v1_F _v2_ring (sum _v1_F
    _v2_ring _v3_left _v5_leftValues) (add _v1_F _v2_ring (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousRight)) (sum _v1_F _v2_ring _v13_previousRight (fun
    (_v53_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v53_tailIndex)))))) (add_left_comm _v1_F _v2_ring
    (_v17_successorRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousRight)) (sum _v1_F _v2_ring
    _v3_left _v5_leftValues) (sum _v1_F _v2_ring _v13_previousRight (fun (_v54_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousRight)) => (_v17_successorRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousRight _v54_tailIndex)))))))))) _v4_right)
    _v6_rightValues)

abbrev IsUnit (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : Prop :=
  (Exists (fun (_v4_candidate : _v1_F) => ((mul _v1_F _v2_ring _v4_candidate _v3_x) = (one _v1_F _v2_ring))))

abbrev Field (_v1_F : Type) : Type _ :=
  (PSigma (fun (_v2_ring : (CommRing _v1_F)) => (PSigma (fun (_v5_inverse : (∀ (_v3_x : _v1_F), (∀ (_v4_nonzero : (IsUnit _v1_F
    _v2_ring _v3_x)), _v1_F))) => (And ((((one _v1_F _v2_ring) = (zero _v1_F _v2_ring)) → False) : Prop) (And ((∀ (_v6_x : _v1_F),
    (((((IsUnit _v1_F _v2_ring _v6_x) → False) : Prop) → (_v6_x = (zero _v1_F _v2_ring))) : Prop)) : Prop) ((∀ (_v7_x : _v1_F),
    ((∀ (_v8_nonzero : (IsUnit _v1_F _v2_ring _v7_x)), ((mul _v1_F _v2_ring (_v5_inverse _v7_x _v8_nonzero) _v7_x) = (one _v1_F
    _v2_ring))) : Prop)) : Prop)))))))

def fieldRing (_v1_F : Type) (_v2_field : (Field _v1_F)) : (CommRing _v1_F) :=
  (PSigma.fst _v2_field)

abbrev HomLaws (_v1_F : Type) (_v2_G : Type) (_v3_source : (CommRing _v1_F)) (_v4_target : (CommRing _v2_G)) (_v6_map : (∀ (_v5_scalar : _v1_F), _v2_G)) : Prop :=
  (And ((_v6_map (zero _v1_F _v3_source)) = (zero _v2_G _v4_target)) (And ((_v6_map (one _v1_F _v3_source)) = (one _v2_G
    _v4_target)) (And ((∀ (_v7_x : _v1_F), ((∀ (_v8_y : _v1_F), ((_v6_map (add _v1_F _v3_source _v7_x _v8_y)) = (add _v2_G
    _v4_target (_v6_map _v7_x) (_v6_map _v8_y)))) : Prop)) : Prop) ((∀ (_v9_x : _v1_F), ((∀ (_v10_y : _v1_F), ((_v6_map (mul _v1_F
    _v3_source _v9_x _v10_y)) = (mul _v2_G _v4_target (_v6_map _v9_x) (_v6_map _v10_y)))) : Prop)) : Prop))))

abbrev RingHom (_v1_F : Type) (_v2_G : Type) (_v3_source : (CommRing _v1_F)) (_v4_target : (CommRing _v2_G)) : Type _ :=
  (PSigma (fun (_v6_map : (∀ (_v5_scalar : _v1_F), _v2_G)) => (HomLaws _v1_F _v2_G _v3_source _v4_target _v6_map)))

def mapScalar (_v1_F : Type) (_v2_G : Type) (_v3_source : (CommRing _v1_F)) (_v4_target : (CommRing _v2_G)) (_v5_hom : (RingHom
    _v1_F _v2_G _v3_source _v4_target)) (_v6_value : _v1_F) : _v2_G :=
  ((PSigma.fst _v5_hom) _v6_value)

def expandCoordinates (_v1_F : Type) (_v2_G : Type) (_v3_source : (CommRing _v1_F)) (_v4_target : (CommRing _v2_G)) (_v5_hom :
    (RingHom _v1_F _v2_G _v3_source _v4_target)) (_v6_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v2_G _v6_degree)) (_v8_coordinates :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_degree)) : _v2_G :=
  (sum _v2_G _v4_target _v6_degree (fun (_v9_i : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_degree)) => (mul _v2_G
    _v4_target (mapScalar _v1_F _v2_G _v3_source _v4_target _v5_hom (_v8_coordinates _v9_i)) (_v7_basis _v9_i))))

abbrev UnitWitness (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : Type _ :=
  (PSigma (fun (_v4_inverse : _v1_F) => ((mul _v1_F _v2_ring _v4_inverse _v3_x) = (one _v1_F _v2_ring))))

def sumOver (_v1_F : Type) (_v2_A : Type) (_v3_ring : (CommRing _v1_F)) (_v4_enumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_A)) (_v6_values : (∀ (_v5_entry : _v2_A), _v1_F)) : _v1_F :=
  (sum _v1_F _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_A _v4_enumeration) (fun (_v7_i :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_A
    _v4_enumeration))) => (_v6_values (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_A _v4_enumeration _v7_i))))

def pow (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_F :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => _v1_F) (one _v1_F _v2_ring) (fun (_v6_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_induction :
    _v1_F) => (mul _v1_F _v2_ring _v7_induction _v3_x))) _v4_n)

theorem unitWitness_isUnit (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_witness : (UnitWitness _v1_F _v2_ring _v3_x)) : (IsUnit _v1_F _v2_ring _v3_x) :=
  (Exists.intro (PSigma.fst _v4_witness) (PSigma.snd _v4_witness))

theorem neg_add (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) _v3_x) = (zero _v1_F _v2_ring)) :=
  ((And.left (And.right (And.right (And.right (ring_laws _v1_F _v2_ring))))) _v3_x)

theorem neg_add_cancel (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) : ((add _v1_F _v2_ring (neg
    _v1_F _v2_ring _v3_x) (add _v1_F _v2_ring _v3_x _v4_y)) = _v4_y) :=
  (@Eq.ndrec _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) _v3_x) _v4_y) (fun (_v5_endpoint : _v1_F) =>
    (@Eq _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) (add _v1_F _v2_ring _v3_x _v4_y)) _v5_endpoint)) (@Eq.ndrec _v1_F
    (add _v1_F _v2_ring (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) _v3_x) _v4_y) (fun (_v6_endpoint : _v1_F) => (@Eq _v1_F
    _v6_endpoint (add _v1_F _v2_ring (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) _v3_x) _v4_y))) rfl (add _v1_F _v2_ring (neg
    _v1_F _v2_ring _v3_x) (add _v1_F _v2_ring _v3_x _v4_y)) (add_assoc _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) _v3_x _v4_y))
    _v4_y (@Eq.ndrec _v1_F (add _v1_F _v2_ring (zero _v1_F _v2_ring) _v4_y) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F
    _v2_ring (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) _v3_x) _v4_y) _v7_endpoint)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (neg
    _v1_F _v2_ring _v3_x) _v3_x) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring (neg _v1_F
    _v2_ring _v3_x) _v3_x) _v4_y) (add _v1_F _v2_ring _v8_endpoint _v4_y))) rfl (zero _v1_F _v2_ring) (neg_add _v1_F _v2_ring
    _v3_x)) _v4_y (zero_add _v1_F _v2_ring _v4_y)))

theorem add_left_cancel (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) (_v5_z : _v1_F)
    (_v6_equalSums : ((add _v1_F _v2_ring _v3_x _v4_y) = (add _v1_F _v2_ring _v3_x _v5_z))) : (_v4_y = _v5_z) :=
  (@Eq.ndrec _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) (add _v1_F _v2_ring _v3_x _v4_y)) (fun (_v7_endpoint : _v1_F) =>
    (@Eq _v1_F _v4_y _v7_endpoint)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) (add _v1_F _v2_ring _v3_x
    _v4_y)) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F _v8_endpoint (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) (add _v1_F
    _v2_ring _v3_x _v4_y)))) rfl _v4_y (neg_add_cancel _v1_F _v2_ring _v3_x _v4_y)) _v5_z (@Eq.ndrec _v1_F (add _v1_F _v2_ring
    (neg _v1_F _v2_ring _v3_x) (add _v1_F _v2_ring _v3_x _v5_z)) (fun (_v9_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring
    (neg _v1_F _v2_ring _v3_x) (add _v1_F _v2_ring _v3_x _v4_y)) _v9_endpoint)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring _v3_x _v4_y)
    (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) (add _v1_F _v2_ring _v3_x _v4_y))
    (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) _v10_endpoint))) rfl (add _v1_F _v2_ring _v3_x _v5_z) _v6_equalSums) _v5_z
    (neg_add_cancel _v1_F _v2_ring _v3_x _v5_z)))

theorem add_neg (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((add _v1_F _v2_ring _v3_x (neg _v1_F _v2_ring _v3_x)) = (zero _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) _v3_x) (fun (_v4_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F
    _v2_ring _v3_x (neg _v1_F _v2_ring _v3_x)) _v4_endpoint)) (add_comm _v1_F _v2_ring _v3_x (neg _v1_F _v2_ring _v3_x)) (zero
    _v1_F _v2_ring) (neg_add _v1_F _v2_ring _v3_x))

theorem mul_comm (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) : ((mul _v1_F _v2_ring _v3_x _v4_y) = (mul _v1_F _v2_ring _v4_y _v3_x)) :=
  ((And.left (And.right (And.right (And.right (And.right (And.right (ring_laws _v1_F _v2_ring))))))) _v3_x _v4_y)

theorem left_distrib (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) (_v5_z : _v1_F) : ((mul _v1_F
    _v2_ring _v3_x (add _v1_F _v2_ring _v4_y _v5_z)) = (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_x _v4_y) (mul _v1_F _v2_ring
    _v3_x _v5_z))) :=
  ((And.right (And.right (And.right (And.right (And.right (And.right (And.right (ring_laws _v1_F _v2_ring)))))))) _v3_x _v4_y _v5_z)

theorem mul_zero (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) = (zero _v1_F _v2_ring)) :=
  (add_left_cancel _v1_F _v2_ring (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) (mul _v1_F _v2_ring _v3_x (zero _v1_F
    _v2_ring)) (zero _v1_F _v2_ring) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) (fun (_v4_endpoint : _v1_F)
    => (@Eq _v1_F (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) (mul _v1_F _v2_ring _v3_x (zero _v1_F
    _v2_ring))) _v4_endpoint)) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v3_x (add _v1_F _v2_ring (zero _v1_F _v2_ring) (zero _v1_F
    _v2_ring))) (fun (_v5_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring))
    (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring))) _v5_endpoint)) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v3_x (add _v1_F
    _v2_ring (zero _v1_F _v2_ring) (zero _v1_F _v2_ring))) (fun (_v6_endpoint : _v1_F) => (@Eq _v1_F _v6_endpoint (mul _v1_F
    _v2_ring _v3_x (add _v1_F _v2_ring (zero _v1_F _v2_ring) (zero _v1_F _v2_ring))))) rfl (add _v1_F _v2_ring (mul _v1_F _v2_ring
    _v3_x (zero _v1_F _v2_ring)) (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring))) (left_distrib _v1_F _v2_ring _v3_x (zero _v1_F
    _v2_ring) (zero _v1_F _v2_ring))) (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (zero
    _v1_F _v2_ring) (zero _v1_F _v2_ring)) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring _v3_x (add _v1_F _v2_ring
    (zero _v1_F _v2_ring) (zero _v1_F _v2_ring))) (mul _v1_F _v2_ring _v3_x _v7_endpoint))) rfl (zero _v1_F _v2_ring) (zero_add
    _v1_F _v2_ring (zero _v1_F _v2_ring)))) (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) (zero _v1_F
    _v2_ring)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) (zero _v1_F _v2_ring)) (fun
    (_v8_endpoint : _v1_F) => (@Eq _v1_F _v8_endpoint (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) (zero
    _v1_F _v2_ring)))) rfl (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) (add_zero _v1_F _v2_ring (mul _v1_F _v2_ring _v3_x
    (zero _v1_F _v2_ring))))))

theorem zero_mul (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((mul _v1_F _v2_ring (zero _v1_F _v2_ring) _v3_x) = (zero _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v3_x (zero _v1_F _v2_ring)) (fun (_v4_endpoint : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring
    (zero _v1_F _v2_ring) _v3_x) _v4_endpoint)) (mul_comm _v1_F _v2_ring (zero _v1_F _v2_ring) _v3_x) (zero _v1_F _v2_ring)
    (mul_zero _v1_F _v2_ring _v3_x))

theorem mul_assoc (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) (_v5_z : _v1_F) : ((mul _v1_F
    _v2_ring (mul _v1_F _v2_ring _v3_x _v4_y) _v5_z) = (mul _v1_F _v2_ring _v3_x (mul _v1_F _v2_ring _v4_y _v5_z))) :=
  ((And.left (And.right (And.right (And.right (And.right (ring_laws _v1_F _v2_ring)))))) _v3_x _v4_y _v5_z)

theorem one_mul (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((mul _v1_F _v2_ring (one _v1_F _v2_ring) _v3_x) = _v3_x) :=
  ((And.left (And.right (And.right (And.right (And.right (And.right (And.right (ring_laws _v1_F _v2_ring)))))))) _v3_x)

theorem mul_one (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((mul _v1_F _v2_ring _v3_x (one _v1_F _v2_ring)) = _v3_x) :=
  (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (one _v1_F _v2_ring) _v3_x) (fun (_v4_endpoint : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring
    _v3_x (one _v1_F _v2_ring)) _v4_endpoint)) (mul_comm _v1_F _v2_ring _v3_x (one _v1_F _v2_ring)) _v3_x (one_mul _v1_F _v2_ring
    _v3_x))

theorem mul_sum (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_scalar : _v1_F) (_v5_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) : ((mul _v1_F _v2_ring
    _v4_scalar (sum _v1_F _v2_ring _v3_n _v5_values)) = (sum _v1_F _v2_ring _v3_n (fun (_v6_i :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (mul _v1_F _v2_ring _v4_scalar (_v5_values _v6_i))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v8_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_length)), ((mul _v1_F _v2_ring _v4_scalar
    (sum _v1_F _v2_ring _v7_length _v8_values)) = (sum _v1_F _v2_ring _v7_length (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_length)) => (mul _v1_F _v2_ring _v4_scalar (_v8_values _v9_index)))))) :
    Prop)) (fun (_v10_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (mul_zero _v1_F _v2_ring _v4_scalar)) (fun (_v11_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_induction : ((∀ (_v12_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v11_previous)), ((mul _v1_F _v2_ring _v4_scalar (sum _v1_F _v2_ring
    _v11_previous _v12_values)) = (sum _v1_F _v2_ring _v11_previous (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (mul _v1_F _v2_ring _v4_scalar (_v12_values
    _v13_index)))))) : Prop)) => (fun (_v15_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous))) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (mul _v1_F
    _v2_ring _v4_scalar (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (mul _v1_F _v2_ring
    _v4_scalar (sum _v1_F _v2_ring _v11_previous (fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v16_index)))))) (fun
    (_v17_replacement : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring _v4_scalar (add _v1_F _v2_ring (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (sum _v1_F _v2_ring _v11_previous (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v18_index)))))) _v17_replacement)) (left_distrib _v1_F
    _v2_ring _v4_scalar (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (sum _v1_F _v2_ring
    _v11_previous (fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v19_index))))) (add _v1_F _v2_ring (mul _v1_F _v2_ring
    _v4_scalar (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (sum _v1_F _v2_ring
    _v11_previous (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (mul _v1_F _v2_ring
    _v4_scalar ((fun (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v21_index))) _v20_index))))) (@Eq.ndrec _v1_F (mul
    _v1_F _v2_ring _v4_scalar (sum _v1_F _v2_ring _v11_previous (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v22_index))))) (fun (_v23_replacement : _v1_F) => (@Eq
    _v1_F (add _v1_F _v2_ring (mul _v1_F _v2_ring _v4_scalar (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous))) (mul _v1_F _v2_ring _v4_scalar (sum _v1_F _v2_ring _v11_previous (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v24_index)))))) (add _v1_F _v2_ring (mul _v1_F _v2_ring
    _v4_scalar (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) _v23_replacement))) rfl (sum
    _v1_F _v2_ring _v11_previous (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (mul
    _v1_F _v2_ring _v4_scalar ((fun (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v26_index))) _v25_index))))
    (_v14_induction (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v27_index))))))))) _v3_n) _v5_values)

theorem pow_succ (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((pow _v1_F _v2_ring _v3_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_n)) = (mul _v1_F _v2_ring (pow _v1_F _v2_ring _v3_x _v4_n) _v3_x))
    :=
  rfl

theorem sum_succ (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_n))) : ((sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_n) _v4_values) = (add _v1_F
    _v2_ring (_v4_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_n)) (sum _v1_F _v2_ring _v3_n (fun (_v5_i :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_n _v5_i)))))) :=
  rfl

theorem right_distrib (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_a : _v1_F) (_v4_b : _v1_F) (_v5_c : _v1_F) : ((mul _v1_F
    _v2_ring (add _v1_F _v2_ring _v3_a _v4_b) _v5_c) = (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v5_c) (mul _v1_F _v2_ring
    _v4_b _v5_c))) :=
  (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v5_c (add _v1_F _v2_ring _v3_a _v4_b)) (fun (_v6_endpoint : _v1_F) => (@Eq _v1_F (mul
    _v1_F _v2_ring (add _v1_F _v2_ring _v3_a _v4_b) _v5_c) _v6_endpoint)) (mul_comm _v1_F _v2_ring (add _v1_F _v2_ring _v3_a
    _v4_b) _v5_c) (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v5_c) (mul _v1_F _v2_ring _v4_b _v5_c)) (@Eq.ndrec _v1_F (add
    _v1_F _v2_ring (mul _v1_F _v2_ring _v5_c _v3_a) (mul _v1_F _v2_ring _v5_c _v4_b)) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F
    (mul _v1_F _v2_ring _v5_c (add _v1_F _v2_ring _v3_a _v4_b)) _v7_endpoint)) (left_distrib _v1_F _v2_ring _v5_c _v3_a _v4_b)
    (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v5_c) (mul _v1_F _v2_ring _v4_b _v5_c)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring
    (mul _v1_F _v2_ring _v3_a _v5_c) (mul _v1_F _v2_ring _v5_c _v4_b)) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F
    _v2_ring (mul _v1_F _v2_ring _v5_c _v3_a) (mul _v1_F _v2_ring _v5_c _v4_b)) _v8_endpoint)) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring _v5_c _v3_a) (fun (_v9_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (mul _v1_F _v2_ring _v5_c _v3_a) (mul
    _v1_F _v2_ring _v5_c _v4_b)) (add _v1_F _v2_ring _v9_endpoint (mul _v1_F _v2_ring _v5_c _v4_b)))) rfl (mul _v1_F _v2_ring
    _v3_a _v5_c) (mul_comm _v1_F _v2_ring _v5_c _v3_a)) (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v5_c) (mul _v1_F _v2_ring
    _v4_b _v5_c)) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v5_c _v4_b) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring
    (mul _v1_F _v2_ring _v3_a _v5_c) (mul _v1_F _v2_ring _v5_c _v4_b)) (add _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v5_c)
    _v10_endpoint))) rfl (mul _v1_F _v2_ring _v4_b _v5_c) (mul_comm _v1_F _v2_ring _v5_c _v4_b)))))

theorem sum_single (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) (_v5_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) (_v7_otherTerms : ((∀ (_v6_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), (((((_v6_other = _v4_index) → False) : Prop) → ((_v5_values
    _v6_other) = (zero _v1_F _v2_ring))) : Prop)) : Prop)) : ((sum _v1_F _v2_ring _v3_n _v5_values) = (_v5_values _v4_index)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v8_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_bound)) => ((∀ (_v10_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_bound)), ((((∀ (_v11_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_bound)), (((((_v11_other = _v9_index) → False) : Prop) → ((_v10_values
    _v11_other) = (zero _v1_F _v2_ring))) : Prop)) : Prop) → ((sum _v1_F _v2_ring _v8_bound _v10_values) = (_v10_values
    _v9_index))) : Prop)) : Prop)) (fun (_v12_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound)))
    => (fun (_v15_otherTerms : ((∀ (_v14_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound))), (((((_v14_other =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound)) → False) : Prop) → ((_v13_values _v14_other) = (zero
    _v1_F _v2_ring))) : Prop)) : Prop)) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (_v13_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound)) (zero _v1_F _v2_ring)) (fun (_v16_endpoint : _v1_F) =>
    (@Eq _v1_F (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound) _v13_values) _v16_endpoint))
    (@Eq.ndrec _v1_F (sum _v1_F _v2_ring _v12_bound (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_bound)) => (_v13_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v17_index)))) (fun
    (_v18_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (_v13_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v12_bound)) (sum _v1_F _v2_ring _v12_bound (fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound))
    => (_v13_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v19_index))))) (add _v1_F _v2_ring
    (_v13_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound)) _v18_endpoint))) rfl (zero _v1_F _v2_ring)
    (@Eq.ndrec _v1_F (sum _v1_F _v2_ring _v12_bound (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_bound)) => (zero _v1_F _v2_ring))) (fun (_v21_endpoint : _v1_F) => (@Eq _v1_F (sum _v1_F _v2_ring _v12_bound (fun
    (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (_v13_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v22_index)))) _v21_endpoint)) (sum_congr _v1_F _v2_ring
    _v12_bound (fun (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (_v13_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v23_index))) (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (zero _v1_F _v2_ring)) (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (_v15_otherTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v25_index) (fun (_v26_equality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v25_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v12_bound _v25_index) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v12_bound _v25_index) (fun (_v27_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v25_index)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound)
    _v27_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound) _v26_equality)))))) (zero _v1_F
    _v2_ring) (sum_const_zero _v1_F _v2_ring _v12_bound))) (_v13_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v12_bound)) (add_zero _v1_F _v2_ring (_v13_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound)))))))
    (fun (_v28_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)) => (fun (_v32_induction : ((∀ (_v30_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v28_bound)), ((((∀ (_v31_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)), (((((_v31_other = _v29_previous) → False) : Prop) →
    ((_v30_values _v31_other) = (zero _v1_F _v2_ring))) : Prop)) : Prop) → ((sum _v1_F _v2_ring _v28_bound _v30_values) =
    (_v30_values _v29_previous))) : Prop)) : Prop)) => (fun (_v33_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))) => (fun (_v35_otherTerms : ((∀ (_v34_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))),
    (((((_v34_other = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) → False) : Prop) →
    ((_v33_values _v34_other) = (zero _v1_F _v2_ring))) : Prop)) : Prop)) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))) (fun (_v36_endpoint : _v1_F) => (@Eq _v1_F
    (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound) _v33_values) _v36_endpoint)) (@Eq.ndrec
    _v1_F (sum _v1_F _v2_ring _v28_bound (fun (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)) =>
    (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v37_index)))) (fun (_v38_endpoint : _v1_F) =>
    (@Eq _v1_F (add _v1_F _v2_ring (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) (sum _v1_F
    _v2_ring _v28_bound (fun (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)) => (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v39_index))))) (add _v1_F _v2_ring (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) _v38_endpoint))) rfl (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) (_v32_induction (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)) => (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v40_index))) (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)) => (fun (_v42_distinct : (((_v41_index = _v29_previous) →
    False) : Prop)) => (_v35_otherTerms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v41_index) (fun
    (_v43_equality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v41_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))) => (_v42_distinct
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSucc_injective _v28_bound _v41_index _v29_previous _v43_equality))))))))
    (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) (@Eq.ndrec _v1_F (add _v1_F
    _v2_ring (zero _v1_F _v2_ring) (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound
    _v29_previous))) (fun (_v44_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))) _v44_endpoint)) (@Eq.ndrec _v1_F
    (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) (fun (_v45_endpoint : _v1_F) => (@Eq _v1_F
    (add _v1_F _v2_ring (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))) (add _v1_F _v2_ring _v45_endpoint
    (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))))) rfl (zero _v1_F _v2_ring)
    (_v35_otherTerms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound) (fun (_v46_equality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v28_bound _v29_previous))) => ((fun (_v47_equality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound
    _v29_previous) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v28_bound _v29_previous) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v28_bound _v29_previous) (fun (_v48_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound)
    _v48_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound) _v47_equality))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound) (fun (_v49_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))
    _v49_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous) _v46_equality))))) (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) (zero_add _v1_F _v2_ring (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)))))))))) _v3_n _v4_index) _v5_values
    _v7_otherTerms)

def prod (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) : _v1_F :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v6_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_length)), _v1_F)) (fun (_v7_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (one
    _v1_F _v2_ring)) (fun (_v8_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_induction : (∀
    (_v9_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_previous)), _v1_F)) => (fun (_v11_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_previous))) => (mul _v1_F _v2_ring (_v11_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v8_previous))
    (_v10_induction (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_previous)) => (_v11_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_previous _v12_index)))))))) _v3_n) _v4_values)

theorem prod_congr (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) (_v7_pointwise : ((∀ (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), ((_v4_left _v6_index) = (_v5_right _v6_index))) : Prop)) : ((prod
    _v1_F _v2_ring _v3_n _v4_left) = (prod _v1_F _v2_ring _v3_n _v5_right)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v9_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_length)), ((∀ (_v10_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_length)), ((∀ (_v12_pointwise : ((∀ (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_length)), ((_v9_left _v11_index) = (_v10_right _v11_index))) : Prop)),
    ((prod _v1_F _v2_ring _v8_length _v9_left) = (prod _v1_F _v2_ring _v8_length _v10_right))) : Prop)) : Prop)) : Prop)) (fun
    (_v13_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (fun (_v14_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v16_pointwise : ((∀ (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v13_left
    _v15_index) = (_v14_right _v15_index))) : Prop)) => rfl))) (fun (_v17_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v22_induction : ((∀ (_v18_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v17_previous)), ((∀ (_v19_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v17_previous)), ((∀ (_v21_pointwise : ((∀ (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)), ((_v18_left _v20_index) = (_v19_right _v20_index))) :
    Prop)), ((prod _v1_F _v2_ring _v17_previous _v18_left) = (prod _v1_F _v2_ring _v17_previous _v19_right))) : Prop)) : Prop)) :
    Prop)) => (fun (_v23_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previous))) => (fun (_v24_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previous))) => (fun (_v26_pointwise : ((∀ (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previous))), ((_v23_left _v25_index) = (_v24_right _v25_index))) :
    Prop)) => (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (_v24_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previous)) (prod _v1_F _v2_ring _v17_previous (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v17_previous)) => (_v23_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v27_index))))) (fun
    (_v28_replacement : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (prod _v1_F _v2_ring _v17_previous (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v29_index))))) _v28_replacement)) (@Eq.ndrec _v1_F
    (_v23_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (fun (_v30_replacement : _v1_F) => (@Eq
    _v1_F (mul _v1_F _v2_ring (_v23_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (prod _v1_F
    _v2_ring _v17_previous (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v31_index))))) (mul _v1_F _v2_ring _v30_replacement
    (prod _v1_F _v2_ring _v17_previous (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) =>
    (_v23_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v32_index))))))) rfl (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (_v26_pointwise
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous))) (mul _v1_F _v2_ring (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (prod _v1_F _v2_ring _v17_previous (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v33_index))))) (@Eq.ndrec _v1_F (prod _v1_F _v2_ring
    _v17_previous (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v34_index)))) (fun (_v35_replacement : _v1_F) => (@Eq
    _v1_F (mul _v1_F _v2_ring (_v24_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) (prod _v1_F
    _v2_ring _v17_previous (fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v36_index))))) (mul _v1_F _v2_ring (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previous)) _v35_replacement))) rfl (prod _v1_F _v2_ring
    _v17_previous (fun (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v37_index)))) (_v22_induction (fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v23_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v38_index))) (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v24_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v39_index))) (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previous)) => (_v26_pointwise
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previous _v40_index))))))))))) _v3_n) _v4_left _v5_right
    _v7_pointwise)

theorem prod_mul (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) : ((prod _v1_F _v2_ring _v3_n (fun (_v6_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (mul _v1_F _v2_ring (_v4_left _v6_factorIndex) (_v5_right
    _v6_factorIndex)))) = (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v3_n _v4_left) (prod _v1_F _v2_ring _v3_n _v5_right))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v8_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_length)), ((∀ (_v9_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_length)), ((prod _v1_F _v2_ring _v7_length (fun
    (_v10_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_length)) => (mul _v1_F _v2_ring (_v8_left
    _v10_factorIndex) (_v9_right _v10_factorIndex)))) = (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v7_length _v8_left) (prod _v1_F
    _v2_ring _v7_length _v9_right)))) : Prop)) : Prop)) (fun (_v11_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (one _v1_F _v2_ring) (one _v1_F _v2_ring)) (fun (_v13_transported : _v1_F) => (@Eq _v1_F
    _v13_transported (mul _v1_F _v2_ring (one _v1_F _v2_ring) (one _v1_F _v2_ring)))) rfl (one _v1_F _v2_ring) (one_mul _v1_F
    _v2_ring (one _v1_F _v2_ring))))) (fun (_v14_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v18_induction : ((∀ (_v15_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v14_previous)), ((∀ (_v16_right
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v14_previous)), ((prod _v1_F _v2_ring _v14_previous (fun
    (_v17_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (mul _v1_F _v2_ring (_v15_left
    _v17_factorIndex) (_v16_right _v17_factorIndex)))) = (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v14_previous _v15_left) (prod
    _v1_F _v2_ring _v14_previous _v16_right)))) : Prop)) : Prop)) => (fun (_v19_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previous))) => (fun (_v20_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previous))) => (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (mul _v1_F
    _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (mul _v1_F _v2_ring (prod _v1_F _v2_ring
    _v14_previous (fun (_v21_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v21_tailIndex)))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v22_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v22_tailIndex)))))) (fun (_v23_transported : _v1_F) =>
    (@Eq _v1_F (mul _v1_F _v2_ring (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v14_previous)) (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (prod _v1_F _v2_ring
    _v14_previous (fun (_v24_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (mul _v1_F
    _v2_ring ((fun (_v25_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v25_tailIndex))) _v24_factorIndex) ((fun
    (_v26_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v26_tailIndex))) _v24_factorIndex)))))
    _v23_transported)) (@Eq.ndrec _v1_F (prod _v1_F _v2_ring _v14_previous (fun (_v27_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (mul _v1_F _v2_ring ((fun (_v28_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v28_tailIndex))) _v27_factorIndex) ((fun
    (_v29_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v29_tailIndex))) _v27_factorIndex)))) (fun
    (_v30_transported : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring (mul _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (prod _v1_F _v2_ring _v14_previous (fun
    (_v31_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (mul _v1_F _v2_ring ((fun
    (_v32_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v32_tailIndex))) _v31_factorIndex) ((fun
    (_v33_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v33_tailIndex))) _v31_factorIndex))))) (mul _v1_F
    _v2_ring (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) _v30_transported))) rfl (mul _v1_F _v2_ring (prod
    _v1_F _v2_ring _v14_previous (fun (_v34_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v34_tailIndex)))) (prod _v1_F _v2_ring
    _v14_previous (fun (_v35_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v35_tailIndex))))) (_v18_induction (fun (_v36_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v36_tailIndex))) (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v37_tailIndex))))) (mul _v1_F _v2_ring (mul _v1_F
    _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous
    (fun (_v38_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v38_tailIndex))))) (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v39_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v39_tailIndex)))))) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (prod _v1_F
    _v2_ring _v14_previous (fun (_v40_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v40_tailIndex)))) (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v41_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v41_tailIndex))))))) (fun (_v42_transported : _v1_F) =>
    (@Eq _v1_F (mul _v1_F _v2_ring (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v14_previous)) (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (mul _v1_F _v2_ring (prod
    _v1_F _v2_ring _v14_previous (fun (_v43_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v43_tailIndex)))) (prod _v1_F _v2_ring
    _v14_previous (fun (_v44_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v44_tailIndex)))))) _v42_transported)) (@Eq.ndrec _v1_F
    (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring
    (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v14_previous (fun (_v45_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v45_tailIndex)))) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (prod _v1_F _v2_ring _v14_previous (fun
    (_v46_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v46_tailIndex)))))) (fun (_v47_transported : _v1_F) =>
    (@Eq _v1_F (mul _v1_F _v2_ring (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v14_previous)) (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (mul _v1_F _v2_ring (prod
    _v1_F _v2_ring _v14_previous (fun (_v48_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v48_tailIndex)))) (prod _v1_F _v2_ring
    _v14_previous (fun (_v49_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v49_tailIndex)))))) _v47_transported)) (@Eq.ndrec _v1_F
    (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring
    (mul _v1_F _v2_ring (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring
    _v14_previous (fun (_v50_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v50_tailIndex))))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v51_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v51_tailIndex)))))) (fun (_v52_transported : _v1_F) =>
    (@Eq _v1_F (mul _v1_F _v2_ring (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v14_previous)) (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (mul _v1_F _v2_ring (prod
    _v1_F _v2_ring _v14_previous (fun (_v53_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v53_tailIndex)))) (prod _v1_F _v2_ring
    _v14_previous (fun (_v54_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v54_tailIndex)))))) _v52_transported)) (@Eq.ndrec _v1_F
    (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring
    (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (prod _v1_F _v2_ring
    _v14_previous (fun (_v55_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v55_tailIndex)))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v56_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v56_tailIndex))))))) (fun (_v57_transported : _v1_F) =>
    (@Eq _v1_F (mul _v1_F _v2_ring (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v14_previous)) (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (mul _v1_F _v2_ring (prod
    _v1_F _v2_ring _v14_previous (fun (_v58_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v58_tailIndex)))) (prod _v1_F _v2_ring
    _v14_previous (fun (_v59_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v59_tailIndex)))))) _v57_transported)) (mul_assoc _v1_F
    _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v14_previous
    (fun (_v60_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v60_tailIndex)))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v61_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v61_tailIndex)))))) (mul _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v62_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v62_tailIndex))))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v63_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v63_tailIndex)))))) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (prod _v1_F
    _v2_ring _v14_previous (fun (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v64_tailIndex)))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v65_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v65_tailIndex)))))) (fun (_v66_transported : _v1_F) =>
    (@Eq _v1_F (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F
    _v2_ring (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (prod _v1_F
    _v2_ring _v14_previous (fun (_v67_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v67_tailIndex)))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v68_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v68_tailIndex))))))) (mul _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) _v66_transported))) rfl (mul _v1_F _v2_ring (mul _v1_F
    _v2_ring (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring
    _v14_previous (fun (_v69_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v69_tailIndex))))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v70_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v70_tailIndex))))) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring
    (mul _v1_F _v2_ring (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring
    _v14_previous (fun (_v71_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v71_tailIndex))))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v72_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v72_tailIndex))))) (fun (_v73_transported : _v1_F) =>
    (@Eq _v1_F _v73_transported (mul _v1_F _v2_ring (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v74_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v74_tailIndex))))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v75_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v75_tailIndex))))))) rfl (mul _v1_F _v2_ring
    (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (prod _v1_F _v2_ring
    _v14_previous (fun (_v76_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v76_tailIndex)))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v77_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v77_tailIndex)))))) (mul_assoc _v1_F _v2_ring
    (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v78_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v78_tailIndex)))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v79_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v79_tailIndex)))))))) (mul _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (mul _v1_F _v2_ring (prod _v1_F
    _v2_ring _v14_previous (fun (_v80_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v80_tailIndex)))) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (prod _v1_F _v2_ring _v14_previous (fun
    (_v81_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v81_tailIndex)))))) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring
    _v14_previous (fun (_v82_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v82_tailIndex))))) (fun (_v83_transported : _v1_F) =>
    (@Eq _v1_F (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F
    _v2_ring (mul _v1_F _v2_ring (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F
    _v2_ring _v14_previous (fun (_v84_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v84_tailIndex))))) (prod _v1_F _v2_ring _v14_previous
    (fun (_v85_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v85_tailIndex)))))) (mul _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring _v83_transported (prod _v1_F
    _v2_ring _v14_previous (fun (_v86_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v86_tailIndex)))))))) rfl (mul _v1_F _v2_ring (prod
    _v1_F _v2_ring _v14_previous (fun (_v87_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v87_tailIndex)))) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (mul_comm _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v88_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v88_tailIndex))))))) (mul _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v14_previous
    (fun (_v89_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v89_tailIndex)))) (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v90_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v90_tailIndex))))))) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v14_previous (fun (_v91_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v91_tailIndex)))) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (prod _v1_F _v2_ring _v14_previous (fun
    (_v92_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v92_tailIndex))))) (fun (_v93_transported : _v1_F) =>
    (@Eq _v1_F (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F
    _v2_ring (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v14_previous (fun (_v94_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v94_tailIndex)))) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (prod _v1_F _v2_ring _v14_previous (fun
    (_v95_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v95_tailIndex)))))) (mul _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) _v93_transported))) rfl (mul _v1_F _v2_ring (prod
    _v1_F _v2_ring _v14_previous (fun (_v96_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v96_tailIndex)))) (mul _v1_F _v2_ring
    (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v97_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v97_tailIndex)))))) (mul_assoc _v1_F _v2_ring (prod
    _v1_F _v2_ring _v14_previous (fun (_v98_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v98_tailIndex)))) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v99_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v99_tailIndex))))))) (mul _v1_F _v2_ring (mul _v1_F
    _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous
    (fun (_v100_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v100_tailIndex))))) (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v101_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v101_tailIndex)))))) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring (mul _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F
    _v2_ring _v14_previous (fun (_v102_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v102_tailIndex))))) (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v103_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v103_tailIndex)))))) (fun (_v104_transported : _v1_F)
    => (@Eq _v1_F _v104_transported (mul _v1_F _v2_ring (mul _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v105_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v105_tailIndex))))) (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v106_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v106_tailIndex)))))))) rfl (mul _v1_F _v2_ring
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (mul _v1_F _v2_ring (prod _v1_F _v2_ring
    _v14_previous (fun (_v107_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v107_tailIndex)))) (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v108_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v108_tailIndex))))))) (mul_assoc _v1_F _v2_ring
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v109_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v109_tailIndex)))) (mul _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (prod _v1_F _v2_ring _v14_previous (fun
    (_v110_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v110_tailIndex))))))))))))) _v3_n) _v4_left _v5_right)

theorem prod_const_one (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((prod _v1_F _v2_ring _v3_n (fun (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (one _v1_F
    _v2_ring))) = (one _v1_F _v2_ring)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((prod _v1_F _v2_ring _v5_length (fun (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)) => (one
    _v1_F _v2_ring))) = (one _v1_F _v2_ring))) rfl (fun (_v7_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v9_induction : ((prod _v1_F _v2_ring _v7_previous (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_previous)) => (one _v1_F _v2_ring))) = (one _v1_F _v2_ring))) => (@Eq.ndrec _v1_F (prod _v1_F _v2_ring _v7_previous (fun
    (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_previous)) => (one _v1_F _v2_ring))) (fun
    (_v11_replacement : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring (one _v1_F _v2_ring) (prod _v1_F _v2_ring _v7_previous (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_previous)) => (one _v1_F _v2_ring)))) _v11_replacement))
    (one_mul _v1_F _v2_ring (prod _v1_F _v2_ring _v7_previous (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_previous)) => (one _v1_F _v2_ring)))) (one _v1_F _v2_ring) _v9_induction))) _v3_n)

theorem prod_single (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) (_v5_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) (_v7_otherFactors : ((∀ (_v6_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), (((((_v6_other = _v4_index) → False) : Prop) → ((_v5_values
    _v6_other) = (one _v1_F _v2_ring))) : Prop)) : Prop)) : ((prod _v1_F _v2_ring _v3_n _v5_values) = (_v5_values _v4_index)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v8_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_bound)) => ((∀ (_v10_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_bound)), ((((∀ (_v11_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_bound)), (((((_v11_other = _v9_index) → False) : Prop) → ((_v10_values
    _v11_other) = (one _v1_F _v2_ring))) : Prop)) : Prop) → ((prod _v1_F _v2_ring _v8_bound _v10_values) = (_v10_values
    _v9_index))) : Prop)) : Prop)) (fun (_v12_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound)))
    => (fun (_v15_otherFactors : ((∀ (_v14_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound))), (((((_v14_other =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound)) → False) : Prop) → ((_v13_values _v14_other) = (one _v1_F
    _v2_ring))) : Prop)) : Prop)) => (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (_v13_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound)) (one _v1_F _v2_ring)) (fun (_v16_endpoint : _v1_F) =>
    (@Eq _v1_F (prod _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound) _v13_values)
    _v16_endpoint)) (@Eq.ndrec _v1_F (prod _v1_F _v2_ring _v12_bound (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (_v13_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v17_index)))) (fun (_v18_endpoint : _v1_F) => (@Eq _v1_F
    (mul _v1_F _v2_ring (_v13_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound)) (prod _v1_F _v2_ring
    _v12_bound (fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (_v13_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v19_index))))) (mul _v1_F _v2_ring (_v13_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound)) _v18_endpoint))) rfl (one _v1_F _v2_ring) (@Eq.ndrec
    _v1_F (prod _v1_F _v2_ring _v12_bound (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) =>
    (one _v1_F _v2_ring))) (fun (_v21_endpoint : _v1_F) => (@Eq _v1_F (prod _v1_F _v2_ring _v12_bound (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (_v13_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v22_index)))) _v21_endpoint)) (prod_congr _v1_F _v2_ring
    _v12_bound (fun (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (_v13_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v23_index))) (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (one _v1_F _v2_ring)) (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_bound)) => (_v15_otherFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v25_index) (fun (_v26_equality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v25_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v12_bound _v25_index) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v12_bound _v25_index) (fun (_v27_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_bound _v25_index)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_bound)
    _v27_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound) _v26_equality)))))) (one _v1_F
    _v2_ring) (prod_const_one _v1_F _v2_ring _v12_bound))) (_v13_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v12_bound)) (mul_one _v1_F _v2_ring (_v13_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_bound)))))))
    (fun (_v28_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)) => (fun (_v32_induction : ((∀ (_v30_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v28_bound)), ((((∀ (_v31_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)), (((((_v31_other = _v29_previous) → False) : Prop) →
    ((_v30_values _v31_other) = (one _v1_F _v2_ring))) : Prop)) : Prop) → ((prod _v1_F _v2_ring _v28_bound _v30_values) =
    (_v30_values _v29_previous))) : Prop)) : Prop)) => (fun (_v33_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))) => (fun (_v35_otherFactors : ((∀ (_v34_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))),
    (((((_v34_other = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) → False) : Prop) →
    ((_v33_values _v34_other) = (one _v1_F _v2_ring))) : Prop)) : Prop)) => (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))) (fun (_v36_endpoint : _v1_F) => (@Eq _v1_F
    (prod _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound) _v33_values) _v36_endpoint))
    (@Eq.ndrec _v1_F (prod _v1_F _v2_ring _v28_bound (fun (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v28_bound)) => (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v37_index)))) (fun
    (_v38_endpoint : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v28_bound)) (prod _v1_F _v2_ring _v28_bound (fun (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound))
    => (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v39_index))))) (mul _v1_F _v2_ring
    (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) _v38_endpoint))) rfl (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) (_v32_induction (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)) => (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v40_index))) (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_bound)) => (fun (_v42_distinct : (((_v41_index = _v29_previous) →
    False) : Prop)) => (_v35_otherFactors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v41_index) (fun
    (_v43_equality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v41_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))) => (_v42_distinct
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSucc_injective _v28_bound _v41_index _v29_previous _v43_equality))))))))
    (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring (one _v1_F _v2_ring) (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)))
    (fun (_v44_endpoint : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))) _v44_endpoint)) (@Eq.ndrec _v1_F
    (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) (fun (_v45_endpoint : _v1_F) => (@Eq _v1_F
    (mul _v1_F _v2_ring (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound)) (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))) (mul _v1_F _v2_ring _v45_endpoint
    (_v33_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous))))) rfl (one _v1_F _v2_ring)
    (_v35_otherFactors (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound) (fun (_v46_equality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v28_bound _v29_previous))) => ((fun (_v47_equality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound
    _v29_previous) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v28_bound _v29_previous) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v28_bound _v29_previous) (fun (_v48_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound)
    _v48_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound) _v47_equality))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound) (fun (_v49_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_bound))
    _v49_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_bound))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous) _v46_equality))))) (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)) (one_mul _v1_F _v2_ring (_v33_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_bound _v29_previous)))))))))) _v3_n _v4_index) _v5_values
    _v7_otherFactors)

theorem prod_succ (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_n))) : ((prod _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_n) _v4_values) = (mul _v1_F
    _v2_ring (_v4_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_n)) (prod _v1_F _v2_ring _v3_n (fun (_v5_i :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_n _v5_i)))))) :=
  rfl

theorem sum_mul (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) (_v5_scalar : _v1_F) : ((mul _v1_F _v2_ring
    (sum _v1_F _v2_ring _v3_n _v4_values) _v5_scalar) = (sum _v1_F _v2_ring _v3_n (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (mul _v1_F _v2_ring (_v4_values _v6_index) _v5_scalar)))) :=
  (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v5_scalar (sum _v1_F _v2_ring _v3_n _v4_values)) (fun (_v7_replacement : _v1_F) => (@Eq
    _v1_F (mul _v1_F _v2_ring (sum _v1_F _v2_ring _v3_n _v4_values) _v5_scalar) _v7_replacement)) (mul_comm _v1_F _v2_ring (sum
    _v1_F _v2_ring _v3_n _v4_values) _v5_scalar) (sum _v1_F _v2_ring _v3_n (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (mul _v1_F _v2_ring (_v4_values _v8_index) _v5_scalar)))
    (@Eq.ndrec _v1_F (sum _v1_F _v2_ring _v3_n (fun (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (mul
    _v1_F _v2_ring _v5_scalar (_v4_values _v9_index)))) (fun (_v10_replacement : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring
    _v5_scalar (sum _v1_F _v2_ring _v3_n _v4_values)) _v10_replacement)) (mul_sum _v1_F _v2_ring _v3_n _v5_scalar _v4_values) (sum
    _v1_F _v2_ring _v3_n (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (mul _v1_F _v2_ring
    (_v4_values _v11_index) _v5_scalar))) (sum_congr _v1_F _v2_ring _v3_n (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (mul _v1_F _v2_ring _v5_scalar (_v4_values _v12_index))) (fun
    (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (mul _v1_F _v2_ring (_v4_values _v13_index)
    _v5_scalar)) (fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (mul_comm _v1_F _v2_ring
    _v5_scalar (_v4_values _v14_index))))))

theorem add_interchange (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_a : _v1_F) (_v4_b : _v1_F) (_v5_c : _v1_F) (_v6_d :
    _v1_F) : ((add _v1_F _v2_ring (add _v1_F _v2_ring _v3_a _v4_b) (add _v1_F _v2_ring _v5_c _v6_d)) = (add _v1_F _v2_ring (add
    _v1_F _v2_ring _v3_a _v5_c) (add _v1_F _v2_ring _v4_b _v6_d))) :=
  (@Eq.ndrec _v1_F (add _v1_F _v2_ring _v3_a (add _v1_F _v2_ring _v4_b (add _v1_F _v2_ring _v5_c _v6_d))) (fun (_v7_endpoint :
    _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring _v3_a _v4_b) (add _v1_F _v2_ring _v5_c _v6_d)) _v7_endpoint))
    (add_assoc _v1_F _v2_ring _v3_a _v4_b (add _v1_F _v2_ring _v5_c _v6_d)) (add _v1_F _v2_ring (add _v1_F _v2_ring _v3_a _v5_c)
    (add _v1_F _v2_ring _v4_b _v6_d)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring _v3_a (add _v1_F _v2_ring _v5_c (add _v1_F _v2_ring
    _v4_b _v6_d))) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring _v3_a (add _v1_F _v2_ring _v4_b (add _v1_F
    _v2_ring _v5_c _v6_d))) _v8_endpoint)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring _v4_b (add _v1_F _v2_ring _v5_c _v6_d)) (fun
    (_v9_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring _v3_a (add _v1_F _v2_ring _v4_b (add _v1_F _v2_ring _v5_c _v6_d)))
    (add _v1_F _v2_ring _v3_a _v9_endpoint))) rfl (add _v1_F _v2_ring _v5_c (add _v1_F _v2_ring _v4_b _v6_d)) (add_left_comm _v1_F
    _v2_ring _v4_b _v5_c _v6_d)) (add _v1_F _v2_ring (add _v1_F _v2_ring _v3_a _v5_c) (add _v1_F _v2_ring _v4_b _v6_d)) (@Eq.ndrec
    _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring _v3_a _v5_c) (add _v1_F _v2_ring _v4_b _v6_d)) (fun (_v10_endpoint : _v1_F) =>
    (@Eq _v1_F _v10_endpoint (add _v1_F _v2_ring (add _v1_F _v2_ring _v3_a _v5_c) (add _v1_F _v2_ring _v4_b _v6_d)))) rfl (add
    _v1_F _v2_ring _v3_a (add _v1_F _v2_ring _v5_c (add _v1_F _v2_ring _v4_b _v6_d))) (add_assoc _v1_F _v2_ring _v3_a _v5_c (add
    _v1_F _v2_ring _v4_b _v6_d)))))

theorem sum_add (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) : ((sum _v1_F _v2_ring _v3_n (fun (_v6_i :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (add _v1_F _v2_ring (_v4_left _v6_i) (_v5_right _v6_i)))) = (add
    _v1_F _v2_ring (sum _v1_F _v2_ring _v3_n _v4_left) (sum _v1_F _v2_ring _v3_n _v5_right))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v8_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_length)), ((∀ (_v9_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_length)), ((sum _v1_F _v2_ring _v7_length (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_length)) => (add _v1_F _v2_ring (_v8_left _v10_index) (_v9_right
    _v10_index)))) = (add _v1_F _v2_ring (sum _v1_F _v2_ring _v7_length _v8_left) (sum _v1_F _v2_ring _v7_length _v9_right)))) :
    Prop)) : Prop)) (fun (_v11_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (@Eq.ndrec _v1_F (add _v1_F _v2_ring (zero _v1_F _v2_ring) (zero _v1_F _v2_ring)) (fun (_v13_replacement : _v1_F) => (@Eq
    _v1_F _v13_replacement (add _v1_F _v2_ring (zero _v1_F _v2_ring) (zero _v1_F _v2_ring)))) rfl (zero _v1_F _v2_ring) (zero_add
    _v1_F _v2_ring (zero _v1_F _v2_ring))))) (fun (_v14_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v18_induction : ((∀ (_v15_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v14_previous)), ((∀ (_v16_right
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v14_previous)), ((sum _v1_F _v2_ring _v14_previous (fun
    (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (add _v1_F _v2_ring (_v15_left _v17_index)
    (_v16_right _v17_index)))) = (add _v1_F _v2_ring (sum _v1_F _v2_ring _v14_previous _v15_left) (sum _v1_F _v2_ring
    _v14_previous _v16_right)))) : Prop)) : Prop)) => (fun (_v19_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previous))) => (fun (_v20_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previous))) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (add _v1_F _v2_ring (sum _v1_F _v2_ring _v14_previous
    (fun (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v21_index)))) (sum _v1_F _v2_ring _v14_previous (fun
    (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v22_index)))))) (fun (_v23_replacement : _v1_F) => (@Eq
    _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v14_previous)) (_v20_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (sum _v1_F _v2_ring
    _v14_previous (fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (add _v1_F _v2_ring
    ((fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v25_index))) _v24_index) ((fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v26_index))) _v24_index))))) _v23_replacement))
    (@Eq.ndrec _v1_F (sum _v1_F _v2_ring _v14_previous (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v14_previous)) => (add _v1_F _v2_ring ((fun (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v28_index))) _v27_index) ((fun
    (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v29_index))) _v27_index)))) (fun (_v30_replacement :
    _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) (sum _v1_F _v2_ring _v14_previous (fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (add _v1_F _v2_ring ((fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v32_index))) _v31_index) ((fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v33_index))) _v31_index))))) (add _v1_F _v2_ring (add
    _v1_F _v2_ring (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) _v30_replacement))) rfl (add _v1_F _v2_ring (sum
    _v1_F _v2_ring _v14_previous (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v34_index)))) (sum _v1_F _v2_ring
    _v14_previous (fun (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v35_index))))) (_v18_induction (fun (_v36_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v36_index))) (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v37_index))))) (add _v1_F _v2_ring (add _v1_F _v2_ring
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (sum _v1_F _v2_ring _v14_previous (fun
    (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v38_index))))) (add _v1_F _v2_ring (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (sum _v1_F _v2_ring _v14_previous (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v39_index)))))) (add_interchange _v1_F _v2_ring
    (_v19_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (sum _v1_F _v2_ring _v14_previous (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v40_index)))) (sum _v1_F _v2_ring _v14_previous (fun
    (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v20_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v41_index)))))))))) _v3_n) _v4_left _v5_right)

theorem sum_swap (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_n) _v3_m)) : ((sum _v1_F _v2_ring _v3_m (fun (_v6_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_m)) => (sum _v1_F _v2_ring _v4_n (_v5_values _v6_row)))) = (sum _v1_F
    _v2_ring _v4_n (fun (_v7_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (sum _v1_F _v2_ring _v3_m (fun
    (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_m)) => ((_v5_values _v8_row) _v7_column)))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v4_n) _v9_length)), ((sum _v1_F _v2_ring _v9_length (fun (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v9_length)) => (sum _v1_F _v2_ring _v4_n (_v10_values _v11_row)))) = (sum _v1_F _v2_ring _v4_n (fun (_v12_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (sum _v1_F _v2_ring _v9_length (fun (_v13_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_length)) => ((_v10_values _v13_row) _v12_column))))))) : Prop)) (fun
    (_v14_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v4_n) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec _v1_F (sum _v1_F _v2_ring _v4_n (fun (_v15_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (zero _v1_F _v2_ring))) (fun (_v16_replacement : _v1_F) => (@Eq
    _v1_F _v16_replacement (sum _v1_F _v2_ring _v4_n (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n))
    => (zero _v1_F _v2_ring))))) rfl (zero _v1_F _v2_ring) (sum_const_zero _v1_F _v2_ring _v4_n))) (fun (_v18_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v23_induction : ((∀ (_v19_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_n)
    _v18_previous)), ((sum _v1_F _v2_ring _v18_previous (fun (_v20_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v18_previous)) => (sum _v1_F _v2_ring _v4_n (_v19_values _v20_row)))) = (sum _v1_F _v2_ring _v4_n (fun (_v21_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (sum _v1_F _v2_ring _v18_previous (fun (_v22_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => ((_v19_values _v22_row) _v21_column))))))) : Prop)) =>
    (fun (_v24_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v4_n) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous))) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring
    (sum _v1_F _v2_ring _v4_n (_v24_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous))) (sum _v1_F
    _v2_ring _v4_n (fun (_v25_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (sum _v1_F _v2_ring
    _v18_previous (fun (_v26_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (((fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v27_index))) _v26_row) _v25_column)))))) (fun
    (_v28_replacement : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (sum _v1_F _v2_ring _v4_n (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous))) (sum _v1_F _v2_ring _v18_previous (fun (_v29_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (sum _v1_F _v2_ring _v4_n ((fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v30_index))) _v29_row))))) _v28_replacement))
    (@Eq.ndrec _v1_F (sum _v1_F _v2_ring _v18_previous (fun (_v31_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v18_previous)) => (sum _v1_F _v2_ring _v4_n ((fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v18_previous)) => (_v24_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v32_index)))
    _v31_row)))) (fun (_v33_replacement : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (sum _v1_F _v2_ring _v4_n (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous))) (sum _v1_F _v2_ring _v18_previous (fun (_v34_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (sum _v1_F _v2_ring _v4_n ((fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v35_index))) _v34_row))))) (add _v1_F _v2_ring (sum
    _v1_F _v2_ring _v4_n (_v24_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous))) _v33_replacement)))
    rfl (sum _v1_F _v2_ring _v4_n (fun (_v36_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (sum _v1_F
    _v2_ring _v18_previous (fun (_v37_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (((fun
    (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v38_index))) _v37_row) _v36_column))))) (_v23_induction
    (fun (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v39_index))))) (sum _v1_F _v2_ring _v4_n (fun
    (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (add _v1_F _v2_ring ((_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous)) _v40_index) ((fun (_v41_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (sum _v1_F _v2_ring _v18_previous (fun (_v42_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (((fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v43_index))) _v42_row) _v41_column)))) _v40_index))))
    (@Eq.ndrec _v1_F (sum _v1_F _v2_ring _v4_n (fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) =>
    (add _v1_F _v2_ring ((_v24_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous)) _v44_index) ((fun
    (_v45_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (sum _v1_F _v2_ring _v18_previous (fun (_v46_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (((fun (_v47_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v47_index))) _v46_row) _v45_column)))) _v44_index))))
    (fun (_v48_replacement : _v1_F) => (@Eq _v1_F _v48_replacement (sum _v1_F _v2_ring _v4_n (fun (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (add _v1_F _v2_ring ((_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous)) _v49_index) ((fun (_v50_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (sum _v1_F _v2_ring _v18_previous (fun (_v51_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (((fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v52_index))) _v51_row) _v50_column)))) _v49_index))))))
    rfl (add _v1_F _v2_ring (sum _v1_F _v2_ring _v4_n (_v24_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v18_previous))) (sum _v1_F _v2_ring _v4_n (fun (_v53_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) =>
    (sum _v1_F _v2_ring _v18_previous (fun (_v54_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (((fun
    (_v55_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v55_index))) _v54_row) _v53_column)))))) (sum_add _v1_F
    _v2_ring _v4_n (_v24_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous)) (fun (_v56_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (sum _v1_F _v2_ring _v18_previous (fun (_v57_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (((fun (_v58_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v58_index))) _v57_row) _v56_column)))))))))) _v3_m)
    _v5_values)

theorem sum_finProductEquiv (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_left :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_values :
    (∀ (_v5_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)), (∀ (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_right)), _v1_F))) : ((sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v4_right) (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v4_right))) =>
    (_v7_values (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v4_right))
    (PSigma (fun (_v9_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_left _v4_right) _v8_index)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v4_right))
    (PSigma (fun (_v10_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_left _v4_right) _v8_index))))) = (sum _v1_F _v2_ring _v4_right (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_right)) => (sum _v1_F _v2_ring _v3_left (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v7_values _v12_index _v11_index)))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v13_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v16_values : (∀ (_v14_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)), (∀ (_v15_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_right)), _v1_F))), ((sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v13_right) (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v13_right))) =>
    (_v16_values (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v13_right))
    (PSigma (fun (_v18_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_left _v13_right) _v17_index)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v13_right))
    (PSigma (fun (_v19_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_left _v13_right) _v17_index))))) = (sum _v1_F _v2_ring _v13_right (fun (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_right)) => (sum _v1_F _v2_ring _v3_left (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v16_values _v21_index _v20_index))))))) : Prop)) (fun
    (_v24_values : (∀ (_v22_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)), (∀ (_v23_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), _v1_F))) => rfl)
    (fun (_v25_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v34_induction : ((∀ (_v28_values : (∀
    (_v26_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)), (∀ (_v27_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)), _v1_F))), ((sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous) (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)))
    => (_v28_values (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous))
    (PSigma (fun (_v30_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v29_index)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v31_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v29_index))))) = (sum
    _v1_F _v2_ring _v25_previous (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (sum
    _v1_F _v2_ring _v3_left (fun (_v33_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v28_values
    _v33_index _v32_index))))))) : Prop)) => (fun (_v37_values : (∀ (_v35_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)), (∀ (_v36_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))),
    _v1_F))) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_left _v25_previous) (fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous))) => ((fun (_v39_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v40_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v39_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v40_second)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v41_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v38_index))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v42_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v38_index))))) (sum
    _v1_F _v2_ring _v3_left (fun (_v43_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values
    _v43_index (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))) (fun (_v44_endpoint : _v1_F) => (@Eq
    _v1_F (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous)) (fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous)))) => (_v37_values (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous))) (PSigma (fun (_v46_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous)) _v45_index)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))) (PSigma (fun (_v47_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous)) _v45_index))))) _v44_endpoint)) (@Eq.ndrec _v1_F (sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)
    _v3_left) (fun (_v48_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)
    _v3_left))) => (xmlSumElim% ((fun (_v49_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous))) => ((fun (_v50_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v51_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v50_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v51_second)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v52_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v49_index))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v53_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v49_index))))) ((fun
    (_v54_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values _v54_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    _v25_previous) _v3_left _v48_index))))) (fun (_v55_endpoint : _v1_F) => (@Eq _v1_F (sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous)) (fun (_v56_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous)))) => (_v37_values (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))) (PSigma (fun (_v57_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous)) _v56_index)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))) (PSigma (fun (_v58_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous)) _v56_index))))) _v55_endpoint)) (sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous) _v3_left) (fun (_v59_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous)))) => (_v37_values (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous))) (PSigma (fun (_v60_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous)) _v59_index)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))) (PSigma (fun (_v61_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_previous)) _v59_index)))) (fun (_v62_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)
    _v3_left))) => (xmlSumElim% ((fun (_v63_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous))) => ((fun (_v64_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v65_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v64_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v65_second)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v66_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v63_index))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v67_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v63_index))))) ((fun
    (_v68_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values _v68_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    _v25_previous) _v3_left _v62_index)))) (fun (_v69_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)
    _v3_left))) => (xmlSumRec% ((fun (_v72_choice : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_left)))) => ((_v37_values (PSigma.fst (xmlSumElim% ((fun (_v74_pairIndex : (PSigma (fun (_v73_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous)))) => (PSigma.mk (PSigma.fst _v74_pairIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v25_previous (PSigma.snd _v74_pairIndex))))) ((fun (_v75_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_left)) => (PSigma.mk _v75_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))
    ((xmlSumElim% ((fun (_v76_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous))) => (xmlSumInl% ((PSigma (fun (_v77_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v78_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v76_leftIndex)))))
    ((fun (_v79_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (xmlSumInr% ((PSigma (fun (_v80_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) (_v79_rightIndex)))) (_v72_choice)))))
    (PSigma.snd (xmlSumElim% ((fun (_v82_pairIndex : (PSigma (fun (_v81_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)))) => (PSigma.mk (PSigma.fst _v82_pairIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous (PSigma.snd _v82_pairIndex))))) ((fun (_v83_firstIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (PSigma.mk _v83_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous)))) ((xmlSumElim% ((fun (_v84_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)))
    => (xmlSumInl% ((PSigma (fun (_v85_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_left)) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v86_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v84_leftIndex)))))
    ((fun (_v87_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (xmlSumInr% ((PSigma (fun (_v88_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) (_v87_rightIndex)))) (_v72_choice)))))) =
    (xmlSumElim% ((fun (_v89_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous))) => ((fun (_v90_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v91_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v90_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v91_second)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v92_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v89_index))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v93_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v89_index))))) ((fun
    (_v94_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values _v94_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous)))) (_v72_choice)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    _v25_previous) _v3_left _v69_index)) ((fun (_v70_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous))) => rfl)) ((fun (_v71_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => rfl))))) (add _v1_F _v2_ring (sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous) (fun (_v95_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)))
    => ((fun (_v96_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v97_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v96_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v97_second)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v98_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v95_index))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v99_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v95_index))))) (sum
    _v1_F _v2_ring _v3_left (fun (_v100_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values
    _v100_index (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))) (sum_finSumSplit _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous) _v3_left (fun (_v101_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)))
    => ((fun (_v102_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v103_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v102_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v103_second)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v104_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v101_index))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v105_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v101_index)))) (fun
    (_v106_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values _v106_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))) (sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous) (fun (_v107_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_previous))) =>
    (sum _v1_F _v2_ring _v3_left (fun (_v108_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values
    _v108_index _v107_index))))) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (sum _v1_F _v2_ring _v25_previous (fun (_v109_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (sum _v1_F _v2_ring _v3_left (fun (_v110_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => ((fun (_v111_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v112_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v111_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v112_second)))) _v110_index _v109_index))))) (sum _v1_F
    _v2_ring _v3_left (fun (_v113_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values _v113_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))) (fun (_v114_endpoint : _v1_F) => (@Eq _v1_F (add
    _v1_F _v2_ring (sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous) (fun (_v115_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left
    _v25_previous))) => ((fun (_v116_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v117_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v116_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v117_second)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v118_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v115_index))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v119_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v115_index))))) (sum
    _v1_F _v2_ring _v3_left (fun (_v120_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values
    _v120_index (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))) _v114_endpoint)) (@Eq.ndrec _v1_F (sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous) (fun (_v121_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)))
    => ((fun (_v122_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v123_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v122_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v123_second)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v124_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v121_index))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v125_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v121_index))))) (fun
    (_v126_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous) (fun (_v127_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)))
    => ((fun (_v128_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v129_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v128_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v129_second)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v130_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v127_index))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v25_previous)) (PSigma (fun (_v131_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_left _v25_previous) _v127_index))))) (sum
    _v1_F _v2_ring _v3_left (fun (_v132_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values
    _v132_index (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))) (add _v1_F _v2_ring _v126_endpoint (sum
    _v1_F _v2_ring _v3_left (fun (_v133_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values
    _v133_index (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous))))))) rfl (sum _v1_F _v2_ring _v25_previous
    (fun (_v134_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (sum _v1_F _v2_ring _v3_left (fun
    (_v135_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => ((fun (_v136_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v137_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v136_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v137_second)))) _v135_index _v134_index)))))
    (_v34_induction (fun (_v138_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v139_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v138_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v139_second)))))) (add _v1_F _v2_ring (sum _v1_F
    _v2_ring _v3_left (fun (_v140_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values _v140_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous)))) (sum _v1_F _v2_ring _v25_previous (fun (_v141_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (sum _v1_F _v2_ring _v3_left (fun (_v142_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => ((fun (_v143_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v144_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v143_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v144_second)))) _v142_index _v141_index)))))) (add_comm
    _v1_F _v2_ring (sum _v1_F _v2_ring _v25_previous (fun (_v145_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_previous)) => (sum _v1_F _v2_ring _v3_left (fun (_v146_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_left)) => ((fun (_v147_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (fun (_v148_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_previous)) => (_v37_values _v147_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_previous _v148_second)))) _v146_index _v145_index))))) (sum _v1_F
    _v2_ring _v3_left (fun (_v149_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_left)) => (_v37_values _v149_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_previous)))))))))) _v4_right) _v7_values)

theorem pow_add (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_m :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((pow _v1_F
    _v2_ring _v3_x (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_m _v5_n)) = (mul _v1_F _v2_ring (pow _v1_F _v2_ring _v3_x
    _v4_m) (pow _v1_F _v2_ring _v3_x _v5_n))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((pow _v1_F _v2_ring _v3_x (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_m _v6_length)) = (mul _v1_F _v2_ring (pow
    _v1_F _v2_ring _v3_x _v4_m) (pow _v1_F _v2_ring _v3_x _v6_length)))) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (pow _v1_F _v2_ring
    _v3_x _v4_m) (one _v1_F _v2_ring)) (fun (_v7_transported : _v1_F) => (@Eq _v1_F _v7_transported (mul _v1_F _v2_ring (pow _v1_F
    _v2_ring _v3_x _v4_m) (one _v1_F _v2_ring)))) rfl (pow _v1_F _v2_ring _v3_x _v4_m) (mul_one _v1_F _v2_ring (pow _v1_F _v2_ring
    _v3_x _v4_m))) (fun (_v8_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_induction : ((pow _v1_F
    _v2_ring _v3_x (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_m _v8_previous)) = (mul _v1_F _v2_ring (pow _v1_F
    _v2_ring _v3_x _v4_m) (pow _v1_F _v2_ring _v3_x _v8_previous)))) => (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (mul _v1_F _v2_ring
    (pow _v1_F _v2_ring _v3_x _v4_m) (pow _v1_F _v2_ring _v3_x _v8_previous)) _v3_x) (fun (_v10_transported : _v1_F) => (@Eq _v1_F
    (mul _v1_F _v2_ring (pow _v1_F _v2_ring _v3_x (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_m _v8_previous)) _v3_x)
    _v10_transported)) (@Eq.ndrec _v1_F (pow _v1_F _v2_ring _v3_x (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_m
    _v8_previous)) (fun (_v11_transported : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring (pow _v1_F _v2_ring _v3_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_m _v8_previous)) _v3_x) (mul _v1_F _v2_ring _v11_transported _v3_x)))
    rfl (mul _v1_F _v2_ring (pow _v1_F _v2_ring _v3_x _v4_m) (pow _v1_F _v2_ring _v3_x _v8_previous)) _v9_induction) (mul _v1_F
    _v2_ring (pow _v1_F _v2_ring _v3_x _v4_m) (mul _v1_F _v2_ring (pow _v1_F _v2_ring _v3_x _v8_previous) _v3_x)) (mul_assoc _v1_F
    _v2_ring (pow _v1_F _v2_ring _v3_x _v4_m) (pow _v1_F _v2_ring _v3_x _v8_previous) _v3_x)))) _v5_n)

abbrev LinearMap (_v1_F : Type) (_v2_sourceSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_targetSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (∀ (_v4_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_targetSize)), (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v2_sourceSize))

def linearIdentity (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (LinearMap _v1_F _v3_size _v3_size) :=
  (fun (_v4_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v5_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_bound)) (fun (_v7_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.dependentCons _v7_bound
    (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_bound))) => _v1_F) (one _v1_F _v2_ring) (fun (_v9_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_bound))
    => (zero _v1_F _v2_ring)))) (fun (_v10_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_bound)) => (fun (_v12_induction :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v10_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.dependentCons _v10_bound (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_bound))) =>
    _v1_F) (zero _v1_F _v2_ring) _v12_induction)))) _v3_size _v4_row))

def applyLinear (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_sourceSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_targetSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_matrix : (LinearMap _v1_F _v3_sourceSize
    _v4_targetSize)) (_v6_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_sourceSize)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_targetSize) :=
  (fun (_v7_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)) => (sum _v1_F _v2_ring _v3_sourceSize (fun
    (_v8_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize)) => (mul _v1_F _v2_ring (_v5_matrix _v7_row
    _v8_column) (_v6_input _v8_column)))))

theorem linearIdentity_apply (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_size)) (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) : (((applyLinear _v1_F _v2_ring _v3_size
    _v3_size (linearIdentity _v1_F _v2_ring _v3_size) _v4_input) _v5_index) = (_v4_input _v5_index)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v6_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_bound)) => ((∀ (_v8_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_bound)), (((applyLinear _v1_F _v2_ring _v6_bound _v6_bound
    (linearIdentity _v1_F _v2_ring _v6_bound) _v8_values) _v7_index) = (_v8_values _v7_index))) : Prop)) (fun (_v9_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_bound))) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (_v10_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) (zero _v1_F _v2_ring)) (fun (_v11_replacement : _v1_F) =>
    (@Eq _v1_F ((applyLinear _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_bound) (linearIdentity _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_bound)) _v10_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) _v11_replacement)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring
    (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) (sum _v1_F _v2_ring _v9_bound (fun
    (_v12_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (mul _v1_F _v2_ring (zero _v1_F _v2_ring)
    (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound _v12_column)))))) (fun (_v13_replacement :
    _v1_F) => (@Eq _v1_F ((applyLinear _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_bound) (linearIdentity _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_bound)) _v10_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) _v13_replacement)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring
    (mul _v1_F _v2_ring (one _v1_F _v2_ring) (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)))
    (sum _v1_F _v2_ring _v9_bound (fun (_v14_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (mul _v1_F
    _v2_ring (zero _v1_F _v2_ring) (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound
    _v14_column)))))) (fun (_v15_replacement : _v1_F) => (@Eq _v1_F ((applyLinear _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_bound) (linearIdentity _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_bound)) _v10_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) _v15_replacement)) (sum_succ _v1_F _v2_ring _v9_bound (fun
    (_v16_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_bound))) => (mul _v1_F _v2_ring ((linearIdentity _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound) _v16_column) (_v10_values _v16_column)))) (add
    _v1_F _v2_ring (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) (sum _v1_F _v2_ring _v9_bound
    (fun (_v17_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (mul _v1_F _v2_ring (zero _v1_F _v2_ring)
    (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound _v17_column)))))) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring (one _v1_F _v2_ring) (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound))) (fun
    (_v18_replacement : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (mul _v1_F _v2_ring (one _v1_F _v2_ring) (_v10_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound))) (sum _v1_F _v2_ring _v9_bound (fun (_v19_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (mul _v1_F _v2_ring (zero _v1_F _v2_ring) (_v10_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound _v19_column)))))) (add _v1_F _v2_ring _v18_replacement (sum
    _v1_F _v2_ring _v9_bound (fun (_v20_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (mul _v1_F
    _v2_ring (zero _v1_F _v2_ring) (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound
    _v20_column)))))))) rfl (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) (one_mul _v1_F
    _v2_ring (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound))))) (add _v1_F _v2_ring (_v10_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) (zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F (sum _v1_F
    _v2_ring _v9_bound (fun (_v21_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (mul _v1_F _v2_ring
    (zero _v1_F _v2_ring) (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound _v21_column))))) (fun
    (_v22_replacement : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (_v10_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) (sum _v1_F _v2_ring _v9_bound (fun (_v23_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (mul _v1_F _v2_ring (zero _v1_F _v2_ring) (_v10_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound _v23_column)))))) (add _v1_F _v2_ring (_v10_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) _v22_replacement))) rfl (zero _v1_F _v2_ring) (@Eq.ndrec
    _v1_F (sum _v1_F _v2_ring _v9_bound (fun (_v24_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (zero
    _v1_F _v2_ring))) (fun (_v25_replacement : _v1_F) => (@Eq _v1_F (sum _v1_F _v2_ring _v9_bound (fun (_v26_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (mul _v1_F _v2_ring (zero _v1_F _v2_ring) (_v10_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound _v26_column))))) _v25_replacement)) (sum_congr _v1_F
    _v2_ring _v9_bound (fun (_v27_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (mul _v1_F _v2_ring
    (zero _v1_F _v2_ring) (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound _v27_column)))) (fun
    (_v28_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (zero _v1_F _v2_ring)) (fun (_v29_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_bound)) => (zero_mul _v1_F _v2_ring (_v10_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_bound _v29_column))))) (zero _v1_F _v2_ring) (sum_const_zero _v1_F
    _v2_ring _v9_bound)))) (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)) (add_zero _v1_F
    _v2_ring (_v10_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_bound)))))) (fun (_v30_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v31_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v30_bound)) => (fun (_v33_induction : ((∀ (_v32_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v30_bound)), (((applyLinear _v1_F _v2_ring _v30_bound _v30_bound (linearIdentity _v1_F _v2_ring _v30_bound) _v32_values)
    _v31_previous) = (_v32_values _v31_previous))) : Prop)) => (fun (_v34_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound)))
    => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (zero _v1_F _v2_ring) (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v31_previous))) (fun (_v35_replacement : _v1_F) => (@Eq
    _v1_F ((applyLinear _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound) (linearIdentity _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound)) _v34_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v31_previous)) _v35_replacement)) (@Eq.ndrec _v1_F (add
    _v1_F _v2_ring (zero _v1_F _v2_ring) ((applyLinear _v1_F _v2_ring _v30_bound _v30_bound (linearIdentity _v1_F _v2_ring
    _v30_bound) (fun (_v36_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v36_column)))) _v31_previous)) (fun (_v37_replacement :
    _v1_F) => (@Eq _v1_F ((applyLinear _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound) (linearIdentity _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound)) _v34_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v31_previous)) _v37_replacement)) (@Eq.ndrec _v1_F (add
    _v1_F _v2_ring (mul _v1_F _v2_ring (zero _v1_F _v2_ring) (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v30_bound))) ((applyLinear _v1_F _v2_ring _v30_bound _v30_bound (linearIdentity _v1_F _v2_ring _v30_bound) (fun (_v38_column
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v38_column)))) _v31_previous)) (fun (_v39_replacement :
    _v1_F) => (@Eq _v1_F ((applyLinear _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound) (linearIdentity _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound)) _v34_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v31_previous)) _v39_replacement)) (sum_succ _v1_F _v2_ring
    _v30_bound (fun (_v40_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound))) => (mul _v1_F _v2_ring ((linearIdentity _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v30_bound _v31_previous) _v40_column) (_v34_values _v40_column)))) (add _v1_F _v2_ring (zero _v1_F _v2_ring) ((applyLinear
    _v1_F _v2_ring _v30_bound _v30_bound (linearIdentity _v1_F _v2_ring _v30_bound) (fun (_v41_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v41_column)))) _v31_previous)) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring (zero _v1_F _v2_ring) (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_bound))) (fun
    (_v42_replacement : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (mul _v1_F _v2_ring (zero _v1_F _v2_ring) (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_bound))) ((applyLinear _v1_F _v2_ring _v30_bound _v30_bound
    (linearIdentity _v1_F _v2_ring _v30_bound) (fun (_v43_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_bound))
    => (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v43_column)))) _v31_previous)) (add _v1_F
    _v2_ring _v42_replacement ((applyLinear _v1_F _v2_ring _v30_bound _v30_bound (linearIdentity _v1_F _v2_ring _v30_bound) (fun
    (_v44_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v44_column)))) _v31_previous)))) rfl (zero _v1_F _v2_ring)
    (zero_mul _v1_F _v2_ring (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_bound))))) (add _v1_F
    _v2_ring (zero _v1_F _v2_ring) (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound
    _v31_previous))) (@Eq.ndrec _v1_F ((applyLinear _v1_F _v2_ring _v30_bound _v30_bound (linearIdentity _v1_F _v2_ring
    _v30_bound) (fun (_v45_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_bound)) => (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v45_column)))) _v31_previous) (fun (_v46_replacement :
    _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (zero _v1_F _v2_ring) ((applyLinear _v1_F _v2_ring _v30_bound _v30_bound
    (linearIdentity _v1_F _v2_ring _v30_bound) (fun (_v47_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_bound))
    => (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v47_column)))) _v31_previous)) (add _v1_F
    _v2_ring (zero _v1_F _v2_ring) _v46_replacement))) rfl (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v30_bound _v31_previous)) (_v33_induction (fun (_v48_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_bound))
    => (_v34_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v48_column)))))) (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v31_previous)) (zero_add _v1_F _v2_ring (_v34_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_bound _v31_previous)))))))) _v3_size _v5_index) _v4_input)

theorem prod_zero (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : ((prod _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_values) = (one _v1_F _v2_ring)) :=
  rfl

theorem prod_swap (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_n) _v3_m)) : ((prod _v1_F _v2_ring _v3_m (fun (_v6_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_m)) => (prod _v1_F _v2_ring _v4_n (_v5_values _v6_row)))) = (prod _v1_F
    _v2_ring _v4_n (fun (_v7_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v3_m (fun
    (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_m)) => ((_v5_values _v8_row) _v7_column)))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_counter : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v4_n) _v9_counter)), ((prod _v1_F _v2_ring _v9_counter (fun (_v11_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_counter)) => (prod _v1_F _v2_ring _v4_n (_v10_values _v11_row)))) =
    (prod _v1_F _v2_ring _v4_n (fun (_v12_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F
    _v2_ring _v9_counter (fun (_v13_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_counter)) => (_v10_values _v13_row
    _v12_column))))))) : Prop)) (fun (_v14_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_n) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (@Eq.ndrec _v1_F (one _v1_F _v2_ring) (fun (_v15_entry : _v1_F) => (@Eq _v1_F (prod _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v16_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (prod _v1_F _v2_ring _v4_n (_v14_values _v16_row)))) _v15_entry))
    (prod_zero _v1_F _v2_ring (fun (_v17_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (prod _v1_F _v2_ring _v4_n (_v14_values _v17_row)))) (prod _v1_F
    _v2_ring _v4_n (fun (_v18_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v19_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_values _v19_row _v18_column))))) (@Eq.ndrec _v1_F (prod _v1_F
    _v2_ring _v4_n (fun (_v20_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v21_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_values _v21_row _v20_column))))) (fun (_v22_entry : _v1_F) =>
    (@Eq _v1_F _v22_entry (prod _v1_F _v2_ring _v4_n (fun (_v23_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n))
    => (prod _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v24_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_values
    _v24_row _v23_column))))))) rfl (one _v1_F _v2_ring) (@Eq.ndrec _v1_F (prod _v1_F _v2_ring _v4_n (fun (_v25_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (one _v1_F _v2_ring))) (fun (_v26_entry : _v1_F) => (@Eq _v1_F
    (prod _v1_F _v2_ring _v4_n (fun (_v27_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v28_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_values
    _v28_row _v27_column))))) _v26_entry)) (prod_congr _v1_F _v2_ring _v4_n (fun (_v29_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v30_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_values _v30_row _v29_column)))) (fun (_v31_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (one _v1_F _v2_ring)) (fun (_v32_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod_zero _v1_F _v2_ring (fun (_v33_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_values
    _v33_row _v32_column))))) (one _v1_F _v2_ring) (prod_const_one _v1_F _v2_ring _v4_n))))) (fun (_v34_counter :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v39_induction : ((∀ (_v35_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_n)
    _v34_counter)), ((prod _v1_F _v2_ring _v34_counter (fun (_v36_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v34_counter)) => (prod _v1_F _v2_ring _v4_n (_v35_values _v36_row)))) = (prod _v1_F _v2_ring _v4_n (fun (_v37_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v38_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v35_values _v38_row _v37_column))))))) : Prop)) => (fun
    (_v40_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v4_n) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter))) => (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (prod
    _v1_F _v2_ring _v4_n (_v40_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter))) (prod _v1_F _v2_ring
    _v34_counter (fun (_v41_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (prod _v1_F _v2_ring _v4_n
    ((fun (_v42_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v42_row))) _v41_row))))) (fun (_v43_entry : _v1_F) =>
    (@Eq _v1_F (prod _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter) (fun (_v44_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter))) =>
    (prod _v1_F _v2_ring _v4_n (_v40_values _v44_row)))) _v43_entry)) (prod_succ _v1_F _v2_ring _v34_counter (fun (_v45_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter))) =>
    (prod _v1_F _v2_ring _v4_n (_v40_values _v45_row)))) (prod _v1_F _v2_ring _v4_n (fun (_v46_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter) (fun (_v47_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter))) =>
    (_v40_values _v47_row _v46_column))))) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v4_n (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter))) (prod _v1_F _v2_ring _v4_n (fun (_v48_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v49_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun (_v50_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v50_row))) _v49_row _v48_column)))))) (fun (_v51_entry :
    _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v4_n (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter))) (prod _v1_F _v2_ring _v34_counter (fun (_v52_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (prod _v1_F _v2_ring _v4_n ((fun (_v53_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v53_row))) _v52_row))))) _v51_entry)) (@Eq.ndrec _v1_F
    (prod _v1_F _v2_ring _v34_counter (fun (_v54_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (prod
    _v1_F _v2_ring _v4_n ((fun (_v55_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v55_row))) _v54_row)))) (fun (_v56_entry : _v1_F) =>
    (@Eq _v1_F (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v4_n (_v40_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v34_counter))) (prod _v1_F _v2_ring _v34_counter (fun (_v57_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v34_counter)) => (prod _v1_F _v2_ring _v4_n ((fun (_v58_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v34_counter)) => (_v40_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v58_row))) _v57_row)))))
    (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v4_n (_v40_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v34_counter))) _v56_entry))) rfl (prod _v1_F _v2_ring _v4_n (fun (_v59_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v60_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun (_v61_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v61_row))) _v60_row _v59_column))))) (_v39_induction
    (fun (_v62_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v62_row))))) (prod _v1_F _v2_ring _v4_n (fun
    (_v63_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter) (fun (_v64_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter))) =>
    (_v40_values _v64_row _v63_column))))) (@Eq.ndrec _v1_F (prod _v1_F _v2_ring _v4_n (fun (_v65_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (mul _v1_F _v2_ring ((_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter)) _v65_column) ((fun (_v66_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v67_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun (_v68_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v68_row))) _v67_row _v66_column)))) _v65_column)))) (fun
    (_v69_entry : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v4_n (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter))) (prod _v1_F _v2_ring _v4_n (fun (_v70_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v71_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun (_v72_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v72_row))) _v71_row _v70_column)))))) _v69_entry))
    (@Eq.ndrec _v1_F (prod _v1_F _v2_ring _v4_n (fun (_v73_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) =>
    (mul _v1_F _v2_ring ((_v40_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter)) _v73_column) ((fun
    (_v74_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v75_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun (_v76_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v76_row))) _v75_row _v74_column)))) _v73_column)))) (fun
    (_v77_entry : _v1_F) => (@Eq _v1_F _v77_entry (prod _v1_F _v2_ring _v4_n (fun (_v78_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (mul _v1_F _v2_ring ((_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter)) _v78_column) ((fun (_v79_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v80_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun (_v81_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v81_row))) _v80_row _v79_column)))) _v78_column))))))
    rfl (mul _v1_F _v2_ring (prod _v1_F _v2_ring _v4_n (_v40_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v34_counter))) (prod _v1_F _v2_ring _v4_n (fun (_v82_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) =>
    (prod _v1_F _v2_ring _v34_counter (fun (_v83_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun
    (_v84_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v84_row))) _v83_row _v82_column)))))) (prod_mul _v1_F
    _v2_ring _v4_n (_v40_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter)) (fun (_v85_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v86_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun (_v87_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v87_row))) _v86_row _v85_column)))))) (prod _v1_F
    _v2_ring _v4_n (fun (_v88_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter) (fun (_v89_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter))) =>
    (_v40_values _v89_row _v88_column))))) (@Eq.ndrec _v1_F (prod _v1_F _v2_ring _v4_n (fun (_v90_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter) (fun (_v91_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter))) =>
    (_v40_values _v91_row _v90_column))))) (fun (_v92_entry : _v1_F) => (@Eq _v1_F _v92_entry (prod _v1_F _v2_ring _v4_n (fun
    (_v93_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter) (fun (_v94_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter))) =>
    (_v40_values _v94_row _v93_column))))))) rfl (prod _v1_F _v2_ring _v4_n (fun (_v95_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (mul _v1_F _v2_ring ((_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter)) _v95_column) ((fun (_v96_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v97_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun (_v98_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v98_row))) _v97_row _v96_column)))) _v95_column))))
    (prod_congr _v1_F _v2_ring _v4_n (fun (_v99_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter) (fun (_v100_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_counter))) =>
    (_v40_values _v100_row _v99_column)))) (fun (_v101_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (mul
    _v1_F _v2_ring ((_v40_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_counter)) _v101_column) ((fun
    (_v102_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod _v1_F _v2_ring _v34_counter (fun (_v103_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => ((fun (_v104_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_counter)) => (_v40_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_counter _v104_row))) _v103_row _v102_column)))) _v101_column)))
    (fun (_v105_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_n)) => (prod_succ _v1_F _v2_ring _v34_counter (fun
    (_v106_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v34_counter))) => (_v40_values _v106_row _v105_column)))))))))))) _v3_m) _v5_values)

theorem pow_zero (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((pow _v1_F _v2_ring _v3_x
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (one _v1_F _v2_ring)) :=
  rfl

theorem neg_unique (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) (_v4_y : _v1_F) (_v5_inverseEquation : ((add _v1_F
    _v2_ring _v4_y _v3_x) = (zero _v1_F _v2_ring))) : (_v4_y = (neg _v1_F _v2_ring _v3_x)) :=
  (add_left_cancel _v1_F _v2_ring _v3_x _v4_y (neg _v1_F _v2_ring _v3_x) (@Eq.ndrec _v1_F (zero _v1_F _v2_ring) (fun (_v6_endpoint
    : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring _v3_x _v4_y) _v6_endpoint)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring _v4_y _v3_x) (fun
    (_v7_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring _v3_x _v4_y) _v7_endpoint)) (add_comm _v1_F _v2_ring _v3_x _v4_y)
    (zero _v1_F _v2_ring) _v5_inverseEquation) (add _v1_F _v2_ring _v3_x (neg _v1_F _v2_ring _v3_x)) (@Eq.ndrec _v1_F (add _v1_F
    _v2_ring _v3_x (neg _v1_F _v2_ring _v3_x)) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F _v8_endpoint (add _v1_F _v2_ring _v3_x
    (neg _v1_F _v2_ring _v3_x)))) rfl (zero _v1_F _v2_ring) (add_neg _v1_F _v2_ring _v3_x))))

theorem mul_neg (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_a : _v1_F) (_v4_b : _v1_F) : ((mul _v1_F _v2_ring _v3_a (neg
    _v1_F _v2_ring _v4_b)) = (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v4_b))) :=
  (neg_unique _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v4_b) (mul _v1_F _v2_ring _v3_a (neg _v1_F _v2_ring _v4_b)) (@Eq.ndrec
    _v1_F (mul _v1_F _v2_ring _v3_a (zero _v1_F _v2_ring)) (fun (_v5_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (mul
    _v1_F _v2_ring _v3_a (neg _v1_F _v2_ring _v4_b)) (mul _v1_F _v2_ring _v3_a _v4_b)) _v5_endpoint)) (@Eq.ndrec _v1_F (mul _v1_F
    _v2_ring _v3_a (add _v1_F _v2_ring (neg _v1_F _v2_ring _v4_b) _v4_b)) (fun (_v6_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F
    _v2_ring (mul _v1_F _v2_ring _v3_a (neg _v1_F _v2_ring _v4_b)) (mul _v1_F _v2_ring _v3_a _v4_b)) _v6_endpoint)) (@Eq.ndrec
    _v1_F (mul _v1_F _v2_ring _v3_a (add _v1_F _v2_ring (neg _v1_F _v2_ring _v4_b) _v4_b)) (fun (_v7_endpoint : _v1_F) => (@Eq
    _v1_F _v7_endpoint (mul _v1_F _v2_ring _v3_a (add _v1_F _v2_ring (neg _v1_F _v2_ring _v4_b) _v4_b)))) rfl (add _v1_F _v2_ring
    (mul _v1_F _v2_ring _v3_a (neg _v1_F _v2_ring _v4_b)) (mul _v1_F _v2_ring _v3_a _v4_b)) (left_distrib _v1_F _v2_ring _v3_a
    (neg _v1_F _v2_ring _v4_b) _v4_b)) (mul _v1_F _v2_ring _v3_a (zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (neg
    _v1_F _v2_ring _v4_b) _v4_b) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring _v3_a (add _v1_F _v2_ring (neg
    _v1_F _v2_ring _v4_b) _v4_b)) (mul _v1_F _v2_ring _v3_a _v8_endpoint))) rfl (zero _v1_F _v2_ring) (neg_add _v1_F _v2_ring
    _v4_b))) (zero _v1_F _v2_ring) (mul_zero _v1_F _v2_ring _v3_a)))

theorem neg_mul (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_a : _v1_F) (_v4_b : _v1_F) : ((mul _v1_F _v2_ring (neg _v1_F
    _v2_ring _v3_a) _v4_b) = (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v4_b))) :=
  (@Eq.ndrec _v1_F (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v4_b _v3_a)) (fun (_v5_endpoint : _v1_F) => (@Eq _v1_F (mul _v1_F
    _v2_ring (neg _v1_F _v2_ring _v3_a) _v4_b) _v5_endpoint)) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v4_b (neg _v1_F _v2_ring
    _v3_a)) (fun (_v6_endpoint : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) _v4_b) _v6_endpoint))
    (mul_comm _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) _v4_b) (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v4_b _v3_a)) (mul_neg
    _v1_F _v2_ring _v4_b _v3_a)) (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v4_b)) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v4_b
    _v3_a) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v4_b _v3_a)) (neg _v1_F _v2_ring
    _v7_endpoint))) rfl (mul _v1_F _v2_ring _v3_a _v4_b) (mul_comm _v1_F _v2_ring _v4_b _v3_a)))

theorem neg_neg (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_x : _v1_F) : ((neg _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x)) = _v3_x) :=
  (@Eq.ndrec _v1_F _v3_x (fun (_v4_endpoint : _v1_F) => (@Eq _v1_F _v4_endpoint _v3_x)) rfl (neg _v1_F _v2_ring (neg _v1_F
    _v2_ring _v3_x)) (neg_unique _v1_F _v2_ring (neg _v1_F _v2_ring _v3_x) _v3_x (add_neg _v1_F _v2_ring _v3_x)))

theorem neg_mul_neg (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_a : _v1_F) (_v4_b : _v1_F) : ((mul _v1_F _v2_ring (neg _v1_F
    _v2_ring _v3_a) (neg _v1_F _v2_ring _v4_b)) = (mul _v1_F _v2_ring _v3_a _v4_b)) :=
  (@Eq.ndrec _v1_F (neg _v1_F _v2_ring (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v4_b))) (fun (_v5_endpoint : _v1_F) => (@Eq
    _v1_F (mul _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) (neg _v1_F _v2_ring _v4_b)) _v5_endpoint)) (@Eq.ndrec _v1_F (neg _v1_F
    _v2_ring (mul _v1_F _v2_ring _v3_a (neg _v1_F _v2_ring _v4_b))) (fun (_v6_endpoint : _v1_F) => (@Eq _v1_F (mul _v1_F _v2_ring
    (neg _v1_F _v2_ring _v3_a) (neg _v1_F _v2_ring _v4_b)) _v6_endpoint)) (neg_mul _v1_F _v2_ring _v3_a (neg _v1_F _v2_ring
    _v4_b)) (neg _v1_F _v2_ring (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v4_b))) (@Eq.ndrec _v1_F (mul _v1_F _v2_ring _v3_a
    (neg _v1_F _v2_ring _v4_b)) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a (neg _v1_F
    _v2_ring _v4_b))) (neg _v1_F _v2_ring _v7_endpoint))) rfl (neg _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v4_b)) (mul_neg _v1_F
    _v2_ring _v3_a _v4_b))) (mul _v1_F _v2_ring _v3_a _v4_b) (neg_neg _v1_F _v2_ring (mul _v1_F _v2_ring _v3_a _v4_b)))

theorem neg_add_distrib (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_a : _v1_F) (_v4_b : _v1_F) : ((neg _v1_F _v2_ring (add
    _v1_F _v2_ring _v3_a _v4_b)) = (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) (neg _v1_F _v2_ring _v4_b))) :=
  (@Eq.ndrec _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) (neg _v1_F _v2_ring _v4_b)) (fun (_v5_endpoint : _v1_F) => (@Eq
    _v1_F _v5_endpoint (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) (neg _v1_F _v2_ring _v4_b)))) rfl (neg _v1_F _v2_ring (add
    _v1_F _v2_ring _v3_a _v4_b)) (neg_unique _v1_F _v2_ring (add _v1_F _v2_ring _v3_a _v4_b) (add _v1_F _v2_ring (neg _v1_F
    _v2_ring _v3_a) (neg _v1_F _v2_ring _v4_b)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (zero _v1_F _v2_ring) (zero _v1_F _v2_ring))
    (fun (_v6_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) (neg _v1_F
    _v2_ring _v4_b)) (add _v1_F _v2_ring _v3_a _v4_b)) _v6_endpoint)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (zero _v1_F _v2_ring)
    (add _v1_F _v2_ring (neg _v1_F _v2_ring _v4_b) _v4_b)) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (add
    _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) (neg _v1_F _v2_ring _v4_b)) (add _v1_F _v2_ring _v3_a _v4_b)) _v7_endpoint))
    (@Eq.ndrec _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) _v3_a) (add _v1_F _v2_ring (neg _v1_F
    _v2_ring _v4_b) _v4_b)) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring (neg _v1_F _v2_ring
    _v3_a) (neg _v1_F _v2_ring _v4_b)) (add _v1_F _v2_ring _v3_a _v4_b)) _v8_endpoint)) (add_interchange _v1_F _v2_ring (neg _v1_F
    _v2_ring _v3_a) (neg _v1_F _v2_ring _v4_b) _v3_a _v4_b) (add _v1_F _v2_ring (zero _v1_F _v2_ring) (add _v1_F _v2_ring (neg
    _v1_F _v2_ring _v4_b) _v4_b)) (@Eq.ndrec _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) _v3_a) (fun (_v9_endpoint :
    _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (add _v1_F _v2_ring (neg _v1_F _v2_ring _v3_a) _v3_a) (add _v1_F _v2_ring (neg _v1_F
    _v2_ring _v4_b) _v4_b)) (add _v1_F _v2_ring _v9_endpoint (add _v1_F _v2_ring (neg _v1_F _v2_ring _v4_b) _v4_b)))) rfl (zero
    _v1_F _v2_ring) (neg_add _v1_F _v2_ring _v3_a))) (add _v1_F _v2_ring (zero _v1_F _v2_ring) (zero _v1_F _v2_ring)) (@Eq.ndrec
    _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring _v4_b) _v4_b) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring
    (zero _v1_F _v2_ring) (add _v1_F _v2_ring (neg _v1_F _v2_ring _v4_b) _v4_b)) (add _v1_F _v2_ring (zero _v1_F _v2_ring)
    _v10_endpoint))) rfl (zero _v1_F _v2_ring) (neg_add _v1_F _v2_ring _v4_b))) (zero _v1_F _v2_ring) (add_zero _v1_F _v2_ring
    (zero _v1_F _v2_ring)))))

theorem neg_zero (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) : ((neg _v1_F _v2_ring (zero _v1_F _v2_ring)) = (zero _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (zero _v1_F _v2_ring) (fun (_v3_endpoint : _v1_F) => (@Eq _v1_F _v3_endpoint (zero _v1_F _v2_ring))) rfl (neg
    _v1_F _v2_ring (zero _v1_F _v2_ring)) (neg_unique _v1_F _v2_ring (zero _v1_F _v2_ring) (zero _v1_F _v2_ring) (add_zero _v1_F
    _v2_ring (zero _v1_F _v2_ring))))

theorem sum_neg (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_n)) : ((sum _v1_F _v2_ring _v3_n (fun
    (_v5_negatedIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (neg _v1_F _v2_ring (_v4_values
    _v5_negatedIndex)))) = (neg _v1_F _v2_ring (sum _v1_F _v2_ring _v3_n _v4_values))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v7_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_length)), ((sum _v1_F _v2_ring _v6_length
    (fun (_v8_negatedIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_length)) => (neg _v1_F _v2_ring (_v7_values
    _v8_negatedIndex)))) = (neg _v1_F _v2_ring (sum _v1_F _v2_ring _v6_length _v7_values)))) : Prop)) (fun (_v9_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (@Eq.ndrec _v1_F (neg _v1_F _v2_ring (zero _v1_F _v2_ring)) (fun (_v10_transported : _v1_F) => (@Eq _v1_F _v10_transported
    (neg _v1_F _v2_ring (zero _v1_F _v2_ring)))) rfl (zero _v1_F _v2_ring) (neg_zero _v1_F _v2_ring))) (fun (_v11_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_induction : ((∀ (_v12_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v11_previous)), ((sum _v1_F _v2_ring _v11_previous (fun
    (_v13_negatedIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (neg _v1_F _v2_ring (_v12_values
    _v13_negatedIndex)))) = (neg _v1_F _v2_ring (sum _v1_F _v2_ring _v11_previous _v12_values)))) : Prop)) => (fun (_v15_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previous))) => (@Eq.ndrec _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (neg _v1_F _v2_ring (sum _v1_F _v2_ring _v11_previous
    (fun (_v16_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v16_tailIndex)))))) (fun (_v17_transported : _v1_F) =>
    (@Eq _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous))) (sum _v1_F _v2_ring _v11_previous (fun (_v18_negatedIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (neg _v1_F _v2_ring ((fun (_v19_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v19_tailIndex)))
    _v18_negatedIndex))))) _v17_transported)) (@Eq.ndrec _v1_F (sum _v1_F _v2_ring _v11_previous (fun (_v20_negatedIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (neg _v1_F _v2_ring ((fun (_v21_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v21_tailIndex))) _v20_negatedIndex)))) (fun
    (_v22_transported : _v1_F) => (@Eq _v1_F (add _v1_F _v2_ring (neg _v1_F _v2_ring (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (sum _v1_F _v2_ring _v11_previous (fun
    (_v23_negatedIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (neg _v1_F _v2_ring ((fun
    (_v24_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v24_tailIndex))) _v23_negatedIndex))))) (add _v1_F
    _v2_ring (neg _v1_F _v2_ring (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))
    _v22_transported))) rfl (neg _v1_F _v2_ring (sum _v1_F _v2_ring _v11_previous (fun (_v25_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v25_tailIndex))))) (_v14_induction (fun (_v26_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v26_tailIndex))))) (neg _v1_F _v2_ring (add _v1_F
    _v2_ring (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (sum _v1_F _v2_ring
    _v11_previous (fun (_v27_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v27_tailIndex)))))) (@Eq.ndrec _v1_F (neg _v1_F
    _v2_ring (add _v1_F _v2_ring (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (sum _v1_F
    _v2_ring _v11_previous (fun (_v28_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v28_tailIndex)))))) (fun (_v29_transported
    : _v1_F) => (@Eq _v1_F _v29_transported (neg _v1_F _v2_ring (add _v1_F _v2_ring (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (sum _v1_F _v2_ring _v11_previous (fun (_v30_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v30_tailIndex)))))))) rfl (add _v1_F _v2_ring (neg
    _v1_F _v2_ring (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) (neg _v1_F _v2_ring (sum
    _v1_F _v2_ring _v11_previous (fun (_v31_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v31_tailIndex)))))) (neg_add_distrib _v1_F
    _v2_ring (_v15_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (sum _v1_F _v2_ring
    _v11_previous (fun (_v32_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v32_tailIndex)))))))))) _v3_n) _v4_values)

theorem sum_zero (_v1_F : Type) (_v2_ring : (CommRing _v1_F)) (_v3_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : ((sum _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_values) = (zero _v1_F _v2_ring)) :=
  rfl

theorem field_nontrivial (_v1_F : Type) (_v2_field : (Field _v1_F)) : ((((one _v1_F (fieldRing _v1_F _v2_field)) = (zero _v1_F (fieldRing _v1_F _v2_field))) → False) : Prop) :=
  (And.left (PSigma.snd (PSigma.snd _v2_field)))

theorem field_tight (_v1_F : Type) (_v2_field : (Field _v1_F)) (_v3_x : _v1_F) (_v4_noUnit : (((IsUnit _v1_F (fieldRing _v1_F
    _v2_field) _v3_x) → False) : Prop)) : (_v3_x = (zero _v1_F (fieldRing _v1_F _v2_field))) :=
  ((And.left (And.right (PSigma.snd (PSigma.snd _v2_field)))) _v3_x _v4_noUnit)

def inv (_v1_F : Type) (_v2_field : (Field _v1_F)) (_v3_x : _v1_F) (_v4_nonzero : (IsUnit _v1_F (fieldRing _v1_F _v2_field) _v3_x)) : _v1_F :=
  ((PSigma.fst (PSigma.snd _v2_field)) _v3_x _v4_nonzero)

theorem inv_mul (_v1_F : Type) (_v2_field : (Field _v1_F)) (_v3_x : _v1_F) (_v4_nonzero : (IsUnit _v1_F (fieldRing _v1_F
    _v2_field) _v3_x)) : ((mul _v1_F (fieldRing _v1_F _v2_field) (inv _v1_F _v2_field _v3_x _v4_nonzero) _v3_x) = (one _v1_F
    (fieldRing _v1_F _v2_field))) :=
  ((And.right (And.right (PSigma.snd (PSigma.snd _v2_field)))) _v3_x _v4_nonzero)

end rdpc.MatrixMultiplicationExponent.ScalarAlgebra

end
