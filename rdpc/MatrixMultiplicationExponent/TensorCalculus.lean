import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.TensorCalculus

abbrev Pair (_v1_A : Type) (_v2_B : Type) : Type _ :=
  (PSigma (fun (_v3_first : _v1_A) => _v2_B))

def finEqual (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) : Bool :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v4_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) => (∀ (_v6_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)), Bool)) (fun (_v7_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_size))) => (show Bool from (match (generalizing := false) _v8_other
    with
| (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero .(_v7_size)) => true
| (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc .(_v7_size) _v11_previous) => false)))) (fun (_v12_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_size)) => (fun (_v15_induction : (∀ (_v14_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_size)), Bool))
    => (fun (_v16_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_size))) => (show Bool from (match (generalizing := false) _v16_other with
| (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero .(_v12_size)) => false
| (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc .(_v12_size) _v19_previous) => (_v15_induction _v19_previous))))))) _v1_bound _v2_left) _v3_right)

def rankOne (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v7_first : (∀ (_v6_argument : _v2_X), _v1_F)) (_v9_second
    : (∀ (_v8_argument : _v3_Y), _v1_F)) (_v11_third : (∀ (_v10_argument : _v4_Z), _v1_F)) :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z) :=
  (fun (_v12_x : _v2_X) => (fun (_v13_y : _v3_Y) => (fun (_v14_z : _v4_Z) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (_v7_first _v12_x) (_v9_second _v13_y))
    (_v11_third _v14_z)))))

def sumRankOne (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v6_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀
    (_v7_argument : _v2_X), _v1_F) _v6_rankBound)) (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀
    (_v9_argument : _v3_Y), _v1_F) _v6_rankBound)) (_v12_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀
    (_v11_argument : _v4_Z), _v1_F) _v6_rankBound)) : (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y
    _v4_Z) :=
  (fun (_v13_x : _v2_X) => (fun (_v14_y : _v3_Y) => (fun (_v15_z : _v4_Z) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v5_ring _v6_rankBound (fun (_v16_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rankBound)) => ((rankOne
    _v1_F _v2_X _v3_Y _v4_Z _v5_ring (_v8_first _v16_term) (_v10_second _v16_term) (_v12_third _v16_term)) _v13_x _v14_y
    _v15_z))))))

abbrev RankDecomposition (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v6_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v7_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v9_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v8_argument : _v2_X), _v1_F) _v7_rankBound))
    => (PSigma (fun (_v11_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v10_argument : _v3_Y), _v1_F)
    _v7_rankBound)) => (PSigma (fun (_v13_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v12_argument : _v4_Z),
    _v1_F) _v7_rankBound)) => ((∀ (_v14_x : _v2_X), ((∀ (_v15_y : _v3_Y), ((∀ (_v16_z : _v4_Z), ((_v6_tensor _v14_x _v15_y _v16_z)
    = ((sumRankOne _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v7_rankBound _v9_first _v11_second _v13_third) _v14_x _v15_y _v16_z))) :
    Prop)) : Prop)) : Prop)))))))

def coordinateCastWithValue (_v1_source : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_target :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_equalSizes : (_v1_source = _v2_target)) (_v4_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_source)) : (PSigma (fun (_v5_image :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_target)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_target _v5_image) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_source _v4_index)))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun (_v6_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v7_image :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_transported)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v6_transported _v7_image) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_source _v4_index))))) (PSigma.mk
    _v4_index rfl) _v2_target _v3_equalSizes)

def coordinateCastEquiv (_v1_source : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_target :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_equalSizes : (_v1_source = _v2_target)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Equiv (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_source)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_target)) :=
  (PSigma.mk (fun (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_source)) => (PSigma.fst
    (coordinateCastWithValue _v1_source _v2_target _v3_equalSizes _v4_index))) (PSigma.mk (fun (_v5_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_target)) => (PSigma.fst (coordinateCastWithValue _v2_target _v1_source
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun (_v6_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_transported
    _v1_source)) rfl _v2_target _v3_equalSizes) _v5_index))) (And.intro (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_source)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_source (PSigma.fst (coordinateCastWithValue _v2_target
    _v1_source (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun (_v8_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_transported
    _v1_source)) rfl _v2_target _v3_equalSizes) (PSigma.fst (coordinateCastWithValue _v1_source _v2_target _v3_equalSizes
    _v7_index)))) _v7_index (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_target (PSigma.fst (coordinateCastWithValue _v1_source _v2_target
    _v3_equalSizes _v7_index))) (fun (_v9_transported : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_source (PSigma.fst
    (coordinateCastWithValue _v2_target _v1_source (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun
    (_v10_transported : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v10_transported _v1_source)) rfl _v2_target _v3_equalSizes) (PSigma.fst (coordinateCastWithValue _v1_source _v2_target
    _v3_equalSizes _v7_index))))) _v9_transported)) (PSigma.snd (coordinateCastWithValue _v2_target _v1_source (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun (_v11_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_transported
    _v1_source)) rfl _v2_target _v3_equalSizes) (PSigma.fst (coordinateCastWithValue _v1_source _v2_target _v3_equalSizes
    _v7_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_source _v7_index) (PSigma.snd
    (coordinateCastWithValue _v1_source _v2_target _v3_equalSizes _v7_index))))) (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_target)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v2_target (PSigma.fst (coordinateCastWithValue _v1_source
    _v2_target _v3_equalSizes (PSigma.fst (coordinateCastWithValue _v2_target _v1_source (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun (_v13_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_transported
    _v1_source)) rfl _v2_target _v3_equalSizes) _v12_index)))) _v12_index (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_source (PSigma.fst
    (coordinateCastWithValue _v2_target _v1_source (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun
    (_v14_transported : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v14_transported _v1_source)) rfl _v2_target _v3_equalSizes) _v12_index))) (fun (_v15_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_target (PSigma.fst (coordinateCastWithValue _v1_source _v2_target
    _v3_equalSizes (PSigma.fst (coordinateCastWithValue _v2_target _v1_source (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun (_v16_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_transported
    _v1_source)) rfl _v2_target _v3_equalSizes) _v12_index))))) _v15_transported)) (PSigma.snd (coordinateCastWithValue _v1_source
    _v2_target _v3_equalSizes (PSigma.fst (coordinateCastWithValue _v2_target _v1_source (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun (_v17_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_transported
    _v1_source)) rfl _v2_target _v3_equalSizes) _v12_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_target
    _v12_index) (PSigma.snd (coordinateCastWithValue _v2_target _v1_source (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_source (fun (_v18_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v18_transported
    _v1_source)) rfl _v2_target _v3_equalSizes) _v12_index))))))))

theorem coordinate_succ_mul (_v1_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_m) _v2_n) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_n
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v2_n))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_m) _v3_bound) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_bound (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m
    _v3_bound)))) rfl (fun (_v4_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v5_induction :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_m) _v4_previous)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m
    _v4_previous)))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v4_previous)
    _v1_m))) (fun (_v6_transported : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_m) _v4_previous) _v1_m)) _v6_transported)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v4_previous)) _v1_m)) (fun (_v7_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_m) _v4_previous)
    _v1_m)) _v7_transported)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_m) _v4_previous)
    (fun (_v8_transported : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v9_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_value _v1_m)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_m) _v4_previous))
    ((fun (_v10_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_value _v1_m)))
    _v8_transported))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v4_previous)) _v5_induction)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v4_previous)
    _v1_m))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m
    _v4_previous)) _v1_m) (fun (_v11_transported : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v12_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_value)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m
    _v4_previous)) _v1_m)) ((fun (_v13_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_value)) _v11_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v4_previous) _v1_m))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v4_previous (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m
    _v4_previous) _v1_m))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v4_previous) _v1_m)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v4_previous) _v1_m)) (fun (_v14_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_transported
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v4_previous)
    _v1_m)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m
    _v4_previous) _v1_m))) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v4_previous
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v4_previous)
    _v1_m)))))) _v2_n)

theorem coordinate_zero_mul (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_n) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_bound) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl (fun (_v3_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v4_induction : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_previous) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => _v4_induction)) _v1_n)

theorem coordinate_mul_comm (_v1_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v2_n) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_n _v1_m)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v3_bound) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_bound _v1_m))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_m) (fun
    (_v4_transported : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v4_transported (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v1_m))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (coordinate_zero_mul _v1_m)) (fun (_v5_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v6_induction : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_m _v5_previous) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previous _v1_m))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_m
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previous _v1_m)) (fun (_v7_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v5_previous) _v1_m)
    _v7_transported)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previous _v1_m) _v1_m)
    (fun (_v8_transported : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v5_previous) _v1_m) _v8_transported)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v5_previous) (fun
    (_v9_transported : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    ((fun (_v10_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v10_value _v1_m)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_m _v5_previous)) ((fun (_v11_value :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_value _v1_m))
    _v9_transported))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previous _v1_m) _v6_induction)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_m (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previous _v1_m))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previous _v1_m)
    _v1_m)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)
    _v1_m) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous) _v1_m) (fun (_v12_transported :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v12_transported
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)
    _v1_m))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_m (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_previous _v1_m)) (coordinate_succ_mul _v5_previous _v1_m))))) _v2_n)

def rowMajorEquiv (_v1_firstSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.FiniteData.Equiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize
    _v2_secondSize)) (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.equivCompose (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize)) (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_firstSize)) (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize)) (rdpc.MatrixMultiplicationExponent.FiniteData.equivCompose
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize
    _v2_secondSize)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_secondSize _v1_firstSize)) (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize)) (coordinateCastEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_secondSize _v1_firstSize) (coordinate_mul_comm _v1_firstSize
    _v2_secondSize)) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_secondSize _v1_firstSize)) (PSigma.mk (fun
    (_v3_coordinates : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize))) => (PSigma.mk (PSigma.snd _v3_coordinates) (PSigma.fst
    _v3_coordinates))) (PSigma.mk (fun (_v4_coordinates : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize))) => (PSigma.mk (PSigma.snd _v4_coordinates) (PSigma.fst
    _v4_coordinates))) (And.intro (fun (_v5_coordinates : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize))) => rfl) (fun (_v6_coordinates : (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_secondSize))) => rfl)))))

def diagonal (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) :=
  (fun (_v4_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (fun (_v5_y :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (fun (_v6_z :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (XMLPrimitives.ifThenElse (finEqual _v3_size _v4_x _v5_y)
    (XMLPrimitives.ifThenElse (finEqual _v3_size _v4_x _v6_z) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))))

def product (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_U : Type) (_v6_V : Type) (_v7_W : Type) (_v8_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v9_left :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v10_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v5_U _v6_V _v7_W)) :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F (Pair _v2_X _v5_U) (Pair _v3_Y _v6_V) (Pair _v4_Z _v7_W)) :=
  (fun (_v11_x : (Pair _v2_X _v5_U)) => (fun (_v12_y : (Pair _v3_Y _v6_V)) => (fun (_v13_z : (Pair _v4_Z _v7_W)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (_v9_left (PSigma.fst _v11_x) (PSigma.fst _v12_y)
    (PSigma.fst _v13_z)) (_v10_right (PSigma.snd _v11_x) (PSigma.snd _v12_y) (PSigma.snd _v13_z))))))

def restrict (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_U : Type) (_v6_V : Type) (_v7_W : Type) (_v8_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v9_firstEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v10_secondEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v11_thirdEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v14_first : (∀ (_v12_target : _v5_U), (∀ (_v13_source :
    _v2_X), _v1_F))) (_v17_second : (∀ (_v15_target : _v6_V), (∀ (_v16_source : _v3_Y), _v1_F))) (_v20_third : (∀ (_v18_target :
    _v7_W), (∀ (_v19_source : _v4_Z), _v1_F))) (_v21_tensor : (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X
    _v3_Y _v4_Z)) : (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v5_U _v6_V _v7_W) :=
  (fun (_v22_x : _v5_U) => (fun (_v23_y : _v6_V) => (fun (_v24_z : _v7_W) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sumOver _v1_F _v2_X _v8_ring _v9_firstEnumeration (fun (_v25_x : _v2_X) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sumOver _v1_F _v3_Y _v8_ring _v10_secondEnumeration (fun (_v26_y : _v3_Y) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sumOver _v1_F _v4_Z _v8_ring _v11_thirdEnumeration (fun (_v27_z : _v4_Z) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (_v14_first _v22_x _v25_x) (_v17_second _v23_y
    _v26_y)) (_v20_third _v24_z _v27_z)) (_v21_tensor _v25_x _v26_y _v27_z)))))))))))

abbrev Restriction (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_U : Type) (_v6_V : Type) (_v7_W : Type)
    (_v8_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v9_firstEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v10_secondEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v11_thirdEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v12_source :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v13_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v5_U _v6_V _v7_W)) : Type _ :=
  (PSigma (fun (_v16_first : (∀ (_v14_target : _v5_U), (∀ (_v15_source : _v2_X), _v1_F))) => (PSigma (fun (_v19_second : (∀
    (_v17_target : _v6_V), (∀ (_v18_source : _v3_Y), _v1_F))) => (PSigma (fun (_v22_third : (∀ (_v20_target : _v7_W), (∀
    (_v21_source : _v4_Z), _v1_F))) => ((∀ (_v23_x : _v5_U), ((∀ (_v24_y : _v6_V), ((∀ (_v25_z : _v7_W), ((_v13_target _v23_x
    _v24_y _v25_z) = ((restrict _v1_F _v2_X _v3_Y _v4_Z _v5_U _v6_V _v7_W _v8_ring _v9_firstEnumeration _v10_secondEnumeration
    _v11_thirdEnumeration _v16_first _v19_second _v22_third _v12_source) _v23_x _v24_y _v25_z))) : Prop)) : Prop)) : Prop)))))))

opaque productDecomposition (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_U : Type) (_v6_V : Type) (_v7_W :
    Type) (_v8_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v9_left :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v10_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v5_U _v6_V _v7_W)) (_v11_leftRank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_rightRank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v13_leftDecomposition : (RankDecomposition _v1_F _v2_X _v3_Y _v4_Z _v8_ring _v9_left _v11_leftRank))
    (_v14_rightDecomposition : (RankDecomposition _v1_F _v5_U _v6_V _v7_W _v8_ring _v10_right _v12_rightRank)) :
    (RankDecomposition _v1_F (Pair _v2_X _v5_U) (Pair _v3_Y _v6_V) (Pair _v4_Z _v7_W) _v8_ring (product _v1_F _v2_X _v3_Y _v4_Z
    _v5_U _v6_V _v7_W _v8_ring _v9_left _v10_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank
    _v12_rightRank)) :=
  (PSigma.mk (fun (_v15_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_leftRank _v12_rightRank))) => ((fun (_v16_indices : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_leftRank) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank))) => (fun (_v17_coordinate : (Pair _v2_X
    _v5_U)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst _v13_leftDecomposition)
    (PSigma.fst _v16_indices)) (PSigma.fst _v17_coordinate)) (((PSigma.fst _v14_rightDecomposition) (PSigma.snd _v16_indices))
    (PSigma.snd _v17_coordinate))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank
    _v12_rightRank)) _v15_term))) (PSigma.mk (fun (_v18_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank _v12_rightRank))) => ((fun (_v19_indices : (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_rightRank))) => (fun (_v20_coordinate : (Pair _v3_Y _v6_V)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst (PSigma.snd _v13_leftDecomposition)) (PSigma.fst _v19_indices)) (PSigma.fst _v20_coordinate))
    (((PSigma.fst (PSigma.snd _v14_rightDecomposition)) (PSigma.snd _v19_indices)) (PSigma.snd _v20_coordinate))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v18_term))) (PSigma.mk (fun
    (_v21_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank
    _v12_rightRank))) => ((fun (_v22_indices : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank))) => (fun (_v23_coordinate : (Pair _v4_Z _v7_W)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst (PSigma.snd (PSigma.snd
    _v13_leftDecomposition))) (PSigma.fst _v22_indices)) (PSigma.fst _v23_coordinate)) (((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_rightDecomposition))) (PSigma.snd _v22_indices)) (PSigma.snd _v23_coordinate))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v21_term))) (fun (_v24_x : (Pair
    _v2_X _v5_U)) => (fun (_v25_y : (Pair _v3_Y _v6_V)) => (fun (_v26_z : (Pair _v4_Z _v7_W)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_leftRank _v12_rightRank) (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank _v12_rightRank))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((fun (_v28_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst _v13_leftDecomposition)
    _v28_leftTerm) (PSigma.fst _v24_x)) (((PSigma.fst (PSigma.snd _v13_leftDecomposition)) _v28_leftTerm) (PSigma.fst _v25_y)))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v13_leftDecomposition))) _v28_leftTerm) (PSigma.fst _v26_z)))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v27_index))) ((fun
    (_v29_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v14_rightDecomposition) _v29_rightTerm) (PSigma.snd _v24_x)) (((PSigma.fst (PSigma.snd
    _v14_rightDecomposition)) _v29_rightTerm) (PSigma.snd _v25_y))) (((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_rightDecomposition))) _v29_rightTerm) (PSigma.snd _v26_z)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v27_index)))))) (fun
    (_v30_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (_v9_left
    (PSigma.fst _v24_x) (PSigma.fst _v25_y) (PSigma.fst _v26_z)) (_v10_right (PSigma.snd _v24_x) (PSigma.snd _v25_y) (PSigma.snd
    _v26_z))) _v30_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v11_leftRank (fun (_v31_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst _v13_leftDecomposition)
    _v31_leftTerm) (PSigma.fst _v24_x)) (((PSigma.fst (PSigma.snd _v13_leftDecomposition)) _v31_leftTerm) (PSigma.fst _v25_y)))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v13_leftDecomposition))) _v31_leftTerm) (PSigma.fst _v26_z)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v12_rightRank (fun (_v32_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst _v14_rightDecomposition)
    _v32_rightTerm) (PSigma.snd _v24_x)) (((PSigma.fst (PSigma.snd _v14_rightDecomposition)) _v32_rightTerm) (PSigma.snd _v25_y)))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v14_rightDecomposition))) _v32_rightTerm) (PSigma.snd _v26_z)))))) (fun (_v33_endpoint
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (_v9_left (PSigma.fst _v24_x)
    (PSigma.fst _v25_y) (PSigma.fst _v26_z)) (_v10_right (PSigma.snd _v24_x) (PSigma.snd _v25_y) (PSigma.snd _v26_z)))
    _v33_endpoint)) (@Eq.ndrec _v1_F (_v10_right (PSigma.snd _v24_x) (PSigma.snd _v25_y) (PSigma.snd _v26_z)) (fun (_v34_endpoint
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (_v9_left (PSigma.fst _v24_x)
    (PSigma.fst _v25_y) (PSigma.fst _v26_z)) (_v10_right (PSigma.snd _v24_x) (PSigma.snd _v25_y) (PSigma.snd _v26_z)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v8_ring _v11_leftRank (fun (_v35_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v13_leftDecomposition) _v35_leftTerm) (PSigma.fst _v24_x)) (((PSigma.fst (PSigma.snd
    _v13_leftDecomposition)) _v35_leftTerm) (PSigma.fst _v25_y))) (((PSigma.fst (PSigma.snd (PSigma.snd _v13_leftDecomposition)))
    _v35_leftTerm) (PSigma.fst _v26_z))))) _v34_endpoint))) (@Eq.ndrec _v1_F (_v9_left (PSigma.fst _v24_x) (PSigma.fst _v25_y)
    (PSigma.fst _v26_z)) (fun (_v36_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (_v9_left (PSigma.fst _v24_x) (PSigma.fst _v25_y) (PSigma.fst _v26_z)) (_v10_right (PSigma.snd _v24_x) (PSigma.snd
    _v25_y) (PSigma.snd _v26_z))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring _v36_endpoint (_v10_right
    (PSigma.snd _v24_x) (PSigma.snd _v25_y) (PSigma.snd _v26_z))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v8_ring _v11_leftRank (fun (_v37_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v13_leftDecomposition) _v37_leftTerm) (PSigma.fst _v24_x)) (((PSigma.fst (PSigma.snd
    _v13_leftDecomposition)) _v37_leftTerm) (PSigma.fst _v25_y))) (((PSigma.fst (PSigma.snd (PSigma.snd _v13_leftDecomposition)))
    _v37_leftTerm) (PSigma.fst _v26_z))))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_leftDecomposition))) (PSigma.fst _v24_x)
    (PSigma.fst _v25_y) (PSigma.fst _v26_z))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v12_rightRank
    (fun (_v38_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v14_rightDecomposition) _v38_rightTerm) (PSigma.snd _v24_x)) (((PSigma.fst (PSigma.snd
    _v14_rightDecomposition)) _v38_rightTerm) (PSigma.snd _v25_y))) (((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_rightDecomposition))) _v38_rightTerm) (PSigma.snd _v26_z))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v14_rightDecomposition))) (PSigma.snd _v24_x) (PSigma.snd _v25_y) (PSigma.snd _v26_z)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_leftRank _v12_rightRank) (fun (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank _v12_rightRank))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((fun (_v40_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst _v13_leftDecomposition)
    _v40_leftTerm) (PSigma.fst _v24_x)) (((PSigma.fst (PSigma.snd _v13_leftDecomposition)) _v40_leftTerm) (PSigma.fst _v25_y)))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v13_leftDecomposition))) _v40_leftTerm) (PSigma.fst _v26_z)))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v39_index))) ((fun
    (_v41_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v14_rightDecomposition) _v41_rightTerm) (PSigma.snd _v24_x)) (((PSigma.fst (PSigma.snd
    _v14_rightDecomposition)) _v41_rightTerm) (PSigma.snd _v25_y))) (((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_rightDecomposition))) _v41_rightTerm) (PSigma.snd _v26_z)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v39_index))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.sum_mul_sum _v1_F _v8_ring _v11_leftRank _v12_rightRank (fun
    (_v42_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v13_leftDecomposition) _v42_leftTerm) (PSigma.fst _v24_x)) (((PSigma.fst (PSigma.snd
    _v13_leftDecomposition)) _v42_leftTerm) (PSigma.fst _v25_y))) (((PSigma.fst (PSigma.snd (PSigma.snd _v13_leftDecomposition)))
    _v42_leftTerm) (PSigma.fst _v26_z)))) (fun (_v43_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_rightRank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst _v14_rightDecomposition) _v43_rightTerm)
    (PSigma.snd _v24_x)) (((PSigma.fst (PSigma.snd _v14_rightDecomposition)) _v43_rightTerm) (PSigma.snd _v25_y))) (((PSigma.fst
    (PSigma.snd (PSigma.snd _v14_rightDecomposition))) _v43_rightTerm) (PSigma.snd _v26_z))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_leftRank _v12_rightRank) (fun (_v44_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank _v12_rightRank))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((fun (_v45_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank _v12_rightRank))) => ((fun (_v46_indices : (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_rightRank))) => (fun (_v47_coordinate : (Pair _v2_X _v5_U)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v13_leftDecomposition) (PSigma.fst _v46_indices)) (PSigma.fst _v47_coordinate)) (((PSigma.fst
    _v14_rightDecomposition) (PSigma.snd _v46_indices)) (PSigma.snd _v47_coordinate))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v45_term))) _v44_term) _v24_x)
    (((fun (_v48_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_leftRank _v12_rightRank))) => ((fun (_v49_indices : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_leftRank) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank))) => (fun (_v50_coordinate : (Pair _v3_Y
    _v6_V)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst (PSigma.snd
    _v13_leftDecomposition)) (PSigma.fst _v49_indices)) (PSigma.fst _v50_coordinate)) (((PSigma.fst (PSigma.snd
    _v14_rightDecomposition)) (PSigma.snd _v49_indices)) (PSigma.snd _v50_coordinate))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v48_term))) _v44_term) _v25_y))
    (((fun (_v51_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_leftRank _v12_rightRank))) => ((fun (_v52_indices : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_leftRank) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank))) => (fun (_v53_coordinate : (Pair _v4_Z
    _v7_W)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst (PSigma.snd (PSigma.snd
    _v13_leftDecomposition))) (PSigma.fst _v52_indices)) (PSigma.fst _v53_coordinate)) (((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_rightDecomposition))) (PSigma.snd _v52_indices)) (PSigma.snd _v53_coordinate))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v51_term))) _v44_term)
    _v26_z)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank _v12_rightRank) (fun (_v54_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank
    _v12_rightRank))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((fun (_v55_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst _v13_leftDecomposition)
    _v55_leftTerm) (PSigma.fst _v24_x)) (((PSigma.fst (PSigma.snd _v13_leftDecomposition)) _v55_leftTerm) (PSigma.fst _v25_y)))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v13_leftDecomposition))) _v55_leftTerm) (PSigma.fst _v26_z)))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v54_index))) ((fun
    (_v56_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v14_rightDecomposition) _v56_rightTerm) (PSigma.snd _v24_x)) (((PSigma.fst (PSigma.snd
    _v14_rightDecomposition)) _v56_rightTerm) (PSigma.snd _v25_y))) (((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_rightDecomposition))) _v56_rightTerm) (PSigma.snd _v26_z)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v54_index))))) (fun (_v57_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank
    _v12_rightRank))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((fun (_v58_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank
    _v12_rightRank))) => ((fun (_v59_indices : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank))) => (fun (_v60_coordinate : (Pair _v2_X _v5_U)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst _v13_leftDecomposition) (PSigma.fst
    _v59_indices)) (PSigma.fst _v60_coordinate)) (((PSigma.fst _v14_rightDecomposition) (PSigma.snd _v59_indices)) (PSigma.snd
    _v60_coordinate))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank))
    _v58_term))) _v57_term) _v24_x) (((fun (_v61_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_leftRank _v12_rightRank))) => ((fun (_v62_indices : (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_leftRank) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_rightRank))) => (fun (_v63_coordinate : (Pair _v3_Y _v6_V)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst (PSigma.snd _v13_leftDecomposition)) (PSigma.fst _v62_indices)) (PSigma.fst _v63_coordinate))
    (((PSigma.fst (PSigma.snd _v14_rightDecomposition)) (PSigma.snd _v62_indices)) (PSigma.snd _v63_coordinate))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v61_term))) _v57_term) _v25_y))
    (((fun (_v64_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_leftRank _v12_rightRank))) => ((fun (_v65_indices : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_leftRank) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rightRank))) => (fun (_v66_coordinate : (Pair _v4_Z
    _v7_W)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst (PSigma.snd (PSigma.snd
    _v13_leftDecomposition))) (PSigma.fst _v65_indices)) (PSigma.fst _v66_coordinate)) (((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_rightDecomposition))) (PSigma.snd _v65_indices)) (PSigma.snd _v66_coordinate))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v64_term))) _v57_term) _v26_z)))
    (fun (_v67_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_leftRank _v12_rightRank))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.mul_three_pairs _v1_F _v8_ring
    (((PSigma.fst _v13_leftDecomposition) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v11_leftRank _v12_rightRank)) _v67_term))) (PSigma.fst _v24_x)) (((PSigma.fst (PSigma.snd _v13_leftDecomposition))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank))
    _v67_term))) (PSigma.fst _v25_y)) (((PSigma.fst (PSigma.snd (PSigma.snd _v13_leftDecomposition))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v67_term))) (PSigma.fst _v26_z))
    (((PSigma.fst _v14_rightDecomposition) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v11_leftRank _v12_rightRank)) _v67_term))) (PSigma.snd _v24_x)) (((PSigma.fst (PSigma.snd _v14_rightDecomposition))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank))
    _v67_term))) (PSigma.snd _v25_y)) (((PSigma.fst (PSigma.snd (PSigma.snd _v14_rightDecomposition))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v11_leftRank _v12_rightRank)) _v67_term))) (PSigma.snd
    _v26_z))))))))))))

opaque restrictionDecomposition (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_U : Type) (_v6_V : Type) (_v7_W :
    Type) (_v8_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v9_firstEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v10_secondEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v11_thirdEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v12_source :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v13_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v5_U _v6_V _v7_W)) (_v14_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v15_restriction : (Restriction _v1_F _v2_X _v3_Y _v4_Z _v5_U _v6_V _v7_W
    _v8_ring _v9_firstEnumeration _v10_secondEnumeration _v11_thirdEnumeration _v12_source _v13_target)) (_v16_decomposition :
    (RankDecomposition _v1_F _v2_X _v3_Y _v4_Z _v8_ring _v12_source _v14_rankBound)) : (RankDecomposition _v1_F _v5_U _v6_V _v7_W
    _v8_ring _v13_target _v14_rankBound) :=
  (PSigma.mk (fun (_v17_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) => (fun (_v18_coordinate :
    _v5_U) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration) (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction)
    _v18_coordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v19_index)) (((PSigma.fst
    _v16_decomposition) _v17_term) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration
    _v19_index))))))) (PSigma.mk (fun (_v20_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) => (fun
    (_v21_coordinate : _v6_V) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration) (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y
    _v10_secondEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v21_coordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v22_index)) (((PSigma.fst (PSigma.snd _v16_decomposition)) _v20_term) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v3_Y _v10_secondEnumeration _v22_index))))))) (PSigma.mk (fun (_v23_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v14_rankBound)) => (fun (_v24_coordinate : _v7_W) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd
    (PSigma.snd _v15_restriction))) _v24_coordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v25_index)) (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v23_term)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v25_index))))))) (fun (_v26_x : _v5_U) =>
    (fun (_v27_y : _v6_V) => (fun (_v28_z : _v7_W) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v8_ring _v14_rankBound (fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v30_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (fun (_v31_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) => (fun (_v32_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring ((PSigma.fst _v15_restriction) _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration
    _v30_row)) (((PSigma.fst _v16_decomposition) _v29_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v30_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v31_column))
    (((PSigma.fst (PSigma.snd _v16_decomposition)) _v29_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v31_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst
    (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v32_depth)) (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v29_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v32_depth)))))))))) (fun (_v33_endpoint :
    _v1_F) => (@Eq _v1_F (_v13_target _v26_x _v27_y _v28_z) _v33_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v34_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (fun (_v35_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) => (fun (_v36_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v14_rankBound (fun
    (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v34_row)) (((PSigma.fst _v16_decomposition)
    _v37_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v34_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v35_column)) (((PSigma.fst (PSigma.snd
    _v16_decomposition)) _v37_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v35_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd (PSigma.snd
    _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v36_depth))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v37_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v4_Z _v11_thirdEnumeration _v36_depth)))))))))) (fun (_v38_endpoint : _v1_F) => (@Eq _v1_F (_v13_target _v26_x _v27_y _v28_z)
    _v38_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v39_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (fun (_v40_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) => (fun (_v41_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring ((PSigma.fst _v15_restriction) _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration
    _v39_row)) ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v40_column))) ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v41_depth))) (_v12_source
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v39_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v40_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v41_depth))))))) (fun (_v42_endpoint :
    _v1_F) => (@Eq _v1_F (_v13_target _v26_x _v27_y _v28_z) _v42_endpoint)) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v15_restriction))) _v26_x _v27_y _v28_z) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v43_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (fun (_v44_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) => (fun (_v45_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v14_rankBound (fun
    (_v46_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v43_row)) (((PSigma.fst _v16_decomposition)
    _v46_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v43_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v44_column)) (((PSigma.fst (PSigma.snd
    _v16_decomposition)) _v46_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v44_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd (PSigma.snd
    _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v45_depth))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v46_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v4_Z _v11_thirdEnumeration _v45_depth)))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree_congr
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v47_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (fun (_v48_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) => (fun (_v49_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring ((PSigma.fst _v15_restriction) _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration
    _v47_row)) ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v48_column))) ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v49_depth))) (_v12_source
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v47_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v48_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v49_depth)))))) (fun (_v50_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (fun (_v51_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) => (fun (_v52_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v14_rankBound (fun
    (_v53_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v50_row)) (((PSigma.fst _v16_decomposition)
    _v53_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v50_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v51_column)) (((PSigma.fst (PSigma.snd
    _v16_decomposition)) _v53_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v51_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd (PSigma.snd
    _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v52_depth))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v53_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v4_Z _v11_thirdEnumeration _v52_depth))))))))) (fun (_v54_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration))) => (fun (_v55_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y
    _v10_secondEnumeration))) => (fun (_v56_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v14_rankBound (fun (_v57_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v56_depth))) ((fun (_v58_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v16_decomposition) _v58_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v54_row)) (((PSigma.fst (PSigma.snd _v16_decomposition)) _v58_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column))) (((PSigma.fst (PSigma.snd
    (PSigma.snd _v16_decomposition))) _v58_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration
    _v56_depth)))) _v57_index)))) (fun (_v59_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v56_depth))) (_v12_source (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v54_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth))) _v59_endpoint)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v56_depth))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v14_rankBound (fun
    (_v60_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v16_decomposition) _v60_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v54_row)) (((PSigma.fst (PSigma.snd _v16_decomposition)) _v60_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column))) (((PSigma.fst (PSigma.snd
    (PSigma.snd _v16_decomposition))) _v60_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration
    _v56_depth)))))) (fun (_v61_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v56_depth))) (_v12_source (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v54_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth))) _v61_endpoint)) (@Eq.ndrec
    _v1_F (_v12_source (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth)) (fun (_v62_endpoint : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring ((PSigma.fst _v15_restriction) _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration
    _v54_row)) ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v55_column))) ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth))) (_v12_source
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v56_depth))) _v62_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring
    _v14_rankBound (fun (_v63_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v16_decomposition) _v63_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v54_row)) (((PSigma.fst (PSigma.snd _v16_decomposition)) _v63_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column))) (((PSigma.fst (PSigma.snd
    (PSigma.snd _v16_decomposition))) _v63_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration
    _v56_depth))))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_decomposition)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v14_rankBound (fun (_v64_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v56_depth))) ((fun (_v65_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v16_decomposition) _v65_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v54_row)) (((PSigma.fst (PSigma.snd _v16_decomposition)) _v65_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column))) (((PSigma.fst (PSigma.snd
    (PSigma.snd _v16_decomposition))) _v65_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration
    _v56_depth)))) _v64_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v8_ring _v14_rankBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring ((PSigma.fst _v15_restriction) _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration
    _v54_row)) ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v55_column))) ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth))) (fun (_v66_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (((PSigma.fst _v16_decomposition)
    _v66_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) (((PSigma.fst
    (PSigma.snd _v16_decomposition)) _v66_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v55_column))) (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v66_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v14_rankBound (fun (_v67_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) (((PSigma.fst _v16_decomposition)
    _v67_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)) (((PSigma.fst (PSigma.snd
    _v16_decomposition)) _v67_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v55_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd (PSigma.snd
    _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v67_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v4_Z _v11_thirdEnumeration _v56_depth)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v8_ring
    _v14_rankBound (fun (_v68_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v56_depth))) ((fun (_v69_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (((PSigma.fst _v16_decomposition) _v69_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v54_row)) (((PSigma.fst (PSigma.snd _v16_decomposition)) _v69_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column))) (((PSigma.fst (PSigma.snd
    (PSigma.snd _v16_decomposition))) _v69_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration
    _v56_depth)))) _v68_index))) (fun (_v70_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)) (((PSigma.fst _v16_decomposition)
    _v70_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v55_column)) (((PSigma.fst (PSigma.snd
    _v16_decomposition)) _v70_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v55_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd (PSigma.snd
    _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v70_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v4_Z _v11_thirdEnumeration _v56_depth))))) (fun (_v71_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v14_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.mul_three_pairs _v1_F _v8_ring ((PSigma.fst
    _v15_restriction) _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row))
    ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v55_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth)) (((PSigma.fst
    _v16_decomposition) _v71_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v54_row))
    (((PSigma.fst (PSigma.snd _v16_decomposition)) _v71_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v55_column)) (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v71_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v56_depth)))))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring _v14_rankBound (fun (_v72_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v73_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (fun (_v74_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) => (fun (_v75_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring ((PSigma.fst _v15_restriction) _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration
    _v73_row)) (((PSigma.fst _v16_decomposition) _v72_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v73_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v74_column))
    (((PSigma.fst (PSigma.snd _v16_decomposition)) _v72_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v74_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst
    (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v75_depth)) (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v72_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v75_depth))))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree_commute_sum _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) _v14_rankBound (fun (_v76_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (fun (_v77_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) => (fun (_v78_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (fun (_v79_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v76_row)) (((PSigma.fst _v16_decomposition)
    _v79_term) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v76_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v77_column)) (((PSigma.fst (PSigma.snd
    _v16_decomposition)) _v79_term) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v77_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd (PSigma.snd
    _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v78_depth))
    (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v79_term) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v4_Z _v11_thirdEnumeration _v78_depth)))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring
    _v14_rankBound (fun (_v80_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration) (fun (_v81_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction)
    _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v81_index)) (((PSigma.fst
    _v16_decomposition) _v80_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration
    _v81_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration) (fun (_v82_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y
    _v10_secondEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v82_index))
    (((PSigma.fst (PSigma.snd _v16_decomposition)) _v80_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v82_index)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v83_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd
    (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration
    _v83_index)) (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v80_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v83_index))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v8_ring _v14_rankBound (fun (_v84_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v85_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (fun (_v86_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) => (fun (_v87_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v8_ring ((PSigma.fst _v15_restriction) _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration
    _v85_row)) (((PSigma.fst _v16_decomposition) _v84_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v9_firstEnumeration _v85_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd
    _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v86_column))
    (((PSigma.fst (PSigma.snd _v16_decomposition)) _v84_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y
    _v10_secondEnumeration _v86_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst
    (PSigma.snd (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z
    _v11_thirdEnumeration _v87_depth)) (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v84_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v87_depth))))))))) (fun (_v88_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize
    _v2_X _v9_firstEnumeration) (fun (_v89_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction) _v26_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v89_index)) (((PSigma.fst _v16_decomposition)
    _v88_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v89_index)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize
    _v3_Y _v10_secondEnumeration) (fun (_v90_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd _v15_restriction)) _v27_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration _v90_index)) (((PSigma.fst (PSigma.snd
    _v16_decomposition)) _v88_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v90_index)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v91_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v11_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd
    (PSigma.snd _v15_restriction))) _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration
    _v91_index)) (((PSigma.fst (PSigma.snd (PSigma.snd _v16_decomposition))) _v88_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v91_index))))))) (fun (_v92_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree_rankOne _v1_F _v8_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v9_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v10_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration) (fun (_v93_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v9_firstEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst _v15_restriction)
    _v26_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v93_index)) (((PSigma.fst
    _v16_decomposition) _v92_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v9_firstEnumeration _v93_index))))
    (fun (_v94_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize
    _v3_Y _v10_secondEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst
    (PSigma.snd _v15_restriction)) _v27_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v10_secondEnumeration
    _v94_index)) (((PSigma.fst (PSigma.snd _v16_decomposition)) _v92_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v3_Y _v10_secondEnumeration _v94_index)))) (fun (_v95_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v11_thirdEnumeration))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v8_ring ((PSigma.fst (PSigma.snd (PSigma.snd _v15_restriction)))
    _v28_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration _v95_index)) (((PSigma.fst (PSigma.snd
    (PSigma.snd _v16_decomposition))) _v92_index) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v11_thirdEnumeration
    _v95_index))))))))))))))

opaque restrictionIdentity (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v6_firstEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v7_secondEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v8_thirdEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v9_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) : (Restriction _v1_F _v2_X _v3_Y _v4_Z _v2_X
    _v3_Y _v4_Z _v5_ring _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_tensor _v9_tensor) :=
  (PSigma.mk (fun (_v10_target : _v2_X) => (fun (_v11_source : _v2_X) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v10_target)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v11_source)))) (PSigma.mk (fun
    (_v12_target : _v3_Y) => (fun (_v13_source : _v3_Y) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F
    _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v12_target)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v13_source)))) (PSigma.mk (fun
    (_v14_target : _v4_Z) => (fun (_v15_source : _v4_Z) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F
    _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v14_target)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v15_source)))) (fun (_v16_x : _v2_X) =>
    (fun (_v17_y : _v3_Y) => (fun (_v18_z : _v4_Z) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration) (fun (_v19_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v20_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v21_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v19_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v20_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v21_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v19_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v20_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v21_depth))))))) (fun (_v22_endpoint : _v1_F)
    => (@Eq _v1_F _v22_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration) (fun (_v23_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v24_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v25_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v23_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v24_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v25_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v23_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v24_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v25_depth))))))))) rfl (_v9_tensor _v16_x
    _v17_y _v18_z) (@Eq.ndrec _v4_Z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)) (fun (_v26_endpoint : _v4_Z) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration) (fun (_v27_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v28_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v29_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v27_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v28_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v29_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v27_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v28_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v29_depth))))))) (_v9_tensor _v16_x _v17_y
    _v26_endpoint))) (@Eq.ndrec _v3_Y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)) (fun (_v30_endpoint : _v3_Y) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration) (fun (_v31_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v32_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v33_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v31_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v32_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v33_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v31_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v32_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v33_depth))))))) (_v9_tensor _v16_x
    _v30_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z))))) (@Eq.ndrec _v2_X
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)) (fun (_v34_endpoint : _v2_X) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration) (fun (_v35_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v36_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v37_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v35_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v36_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v37_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v35_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v36_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v37_depth))))))) (_v9_tensor _v34_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration) (fun (_v38_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v39_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v40_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x) _v38_row)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y) _v39_column))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z) _v40_depth)) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v38_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v39_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v40_depth))))))) (fun (_v41_endpoint : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration) (fun (_v42_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v43_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v44_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v42_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v43_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v44_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v42_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v43_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v44_depth))))))) _v41_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree_congr _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration) (fun (_v45_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v46_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v47_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v45_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v46_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v47_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v45_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v46_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v47_depth)))))) (fun (_v48_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v49_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v50_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x) _v48_row)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y) _v49_column))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z) _v50_depth)) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v48_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v49_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v50_depth)))))) (fun (_v51_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v52_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v53_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth)) (fun (_v54_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x) _v51_row)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y) _v52_column))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z) _v54_endpoint)) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y
    _v7_secondEnumeration)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column)) (fun (_v55_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y
    _v7_secondEnumeration))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x) _v51_row)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y) _v55_endpoint))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)) (fun (_v56_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x) _v56_endpoint)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column))))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth)))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v51_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v52_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v53_depth))))) rfl _v51_row
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt _v2_X _v6_firstEnumeration _v51_row)) _v52_column
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt _v3_Y _v7_secondEnumeration _v52_column)) _v53_depth
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt _v4_Z _v8_thirdEnumeration _v53_depth)))))) (_v9_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree_identity _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v6_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v6_firstEnumeration _v16_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v7_secondEnumeration _v17_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v8_thirdEnumeration _v18_z) (fun (_v57_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v58_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v59_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => (_v9_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration
    _v57_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v58_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v59_depth))))))) _v16_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex _v2_X _v6_firstEnumeration _v16_x)) _v17_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex _v3_Y _v7_secondEnumeration _v17_y)) _v18_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex _v4_Z _v8_thirdEnumeration _v18_z)))))))))

theorem finEqual_spec (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) : (And ((((finEqual _v1_bound _v2_left _v3_right) = true) → (_v2_left = _v3_right)) : Prop) (((_v2_left =
    _v3_right) → ((finEqual _v1_bound _v2_left _v3_right) = true)) : Prop)) :=
  (And.intro ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v4_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) =>
    ((∀ (_v6_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)), ((((finEqual _v4_size _v5_index _v6_other) =
    true) → (_v5_index = _v6_other)) : Prop)) : Prop)) (fun (_v7_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v8_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_size))) => (show ((((finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_size)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v7_size) _v8_other) = true) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v7_size) = _v8_other)) : Prop) from (match (generalizing := false)
    _v8_other with
| (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero .(_v7_size)) => (fun (_v10_trueFlag : (true = true)) => rfl)
| (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc .(_v7_size) _v12_previous) => (fun (_v13_trueFlag : (false = true)) =>
    (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v7_size) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v7_size _v12_previous)) (@Eq.ndrec Bool false (fun (_v14_replacement
    : Bool) => (XMLPrimitives.ifThenElse _v14_replacement False True)) True.intro true _v13_trueFlag))))))) (fun (_v15_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v16_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v15_size)) => (fun (_v18_induction : ((∀ (_v17_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_size)),
    ((((finEqual _v15_size _v16_previous _v17_other) = true) → (_v16_previous = _v17_other)) : Prop)) : Prop)) => (fun (_v19_other
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_size))) =>
    (show ((((finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_size)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_size _v16_previous) _v19_other) = true) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_size _v16_previous) = _v19_other)) : Prop) from (match
    (generalizing := false) _v19_other with
| (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero .(_v15_size)) => (fun (_v21_trueFlag : (false = true)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_size _v16_previous) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_size)) (@Eq.ndrec Bool false (fun (_v22_replacement : Bool) =>
    (XMLPrimitives.ifThenElse _v22_replacement False True)) True.intro true _v21_trueFlag)))
| (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc .(_v15_size) _v24_previousOther) => (fun (_v25_trueFlag : ((finEqual
    _v15_size _v16_previous _v24_previousOther) = true)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v15_size) _v16_previous (fun (_v26_replacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_size)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_size _v16_previous) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_size _v26_replacement))) rfl _v24_previousOther ((_v18_induction
    _v24_previousOther) _v25_trueFlag))))))))) _v1_bound _v2_left) _v3_right) (fun (_v27_sameIndex : (_v2_left = _v3_right)) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound) _v2_left (fun (_v28_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => ((finEqual _v1_bound _v2_left _v28_replacement) = true))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v29_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_size)) => ((finEqual _v29_size _v30_index _v30_index) =
    true)) (fun (_v31_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rfl) (fun (_v32_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v33_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v32_size)) => (fun (_v34_induction : ((finEqual _v32_size _v33_previous _v33_previous) = true)) => _v34_induction)))
    _v1_bound _v2_left) _v3_right _v27_sameIndex)))

theorem finEqual_cases (_v1_dimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_dimension)) (_v3_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_dimension)) : (Or (_v2_left = _v3_right) (((_v2_left = _v3_right) →
    False) : Prop)) :=
  ((@Bool.rec (fun (_v4_test : Bool) => ((((finEqual _v1_dimension _v2_left _v3_right) = _v4_test) → (Or (_v2_left = _v3_right)
    (((_v2_left = _v3_right) → False) : Prop))) : Prop)) (fun (_v5_negative : ((finEqual _v1_dimension _v2_left _v3_right) =
    false)) => (@Or.inr (_v2_left = _v3_right) (((_v2_left = _v3_right) → False) : Prop) (fun (_v6_wouldEqual : (_v2_left =
    _v3_right)) => (rdpc.MatrixMultiplicationExponent.FiniteData.filteredFalse_ne_true (@Eq.ndrec Bool (finEqual _v1_dimension
    _v2_left _v3_right) (fun (_v7_endpoint : Bool) => (@Eq Bool false _v7_endpoint)) (@Eq.ndrec Bool (finEqual _v1_dimension
    _v2_left _v3_right) (fun (_v8_endpoint : Bool) => (@Eq Bool _v8_endpoint (finEqual _v1_dimension _v2_left _v3_right))) rfl
    false _v5_negative) true ((And.right (finEqual_spec _v1_dimension _v2_left _v3_right)) _v6_wouldEqual)))))) (fun (_v9_positive
    : ((finEqual _v1_dimension _v2_left _v3_right) = true)) => (@Or.inl (_v2_left = _v3_right) (((_v2_left = _v3_right) → False) :
    Prop) ((And.left (finEqual_spec _v1_dimension _v2_left _v3_right)) _v9_positive))) (finEqual _v1_dimension _v2_left
    _v3_right)) rfl)

opaque restrictionCompose (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_U : Type) (_v6_V : Type) (_v7_W : Type)
    (_v8_P : Type) (_v9_Q : Type) (_v10_J : Type) (_v11_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v12_firstEnumeration : (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v13_secondEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v14_thirdEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v15_middleFirstEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v5_U)) (_v16_middleSecondEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v6_V)) (_v17_middleThirdEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v7_W)) (_v18_source :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v19_middle :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v5_U _v6_V _v7_W)) (_v20_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v8_P _v9_Q _v10_J)) (_v21_first : (Restriction _v1_F _v2_X _v3_Y
    _v4_Z _v5_U _v6_V _v7_W _v11_ring _v12_firstEnumeration _v13_secondEnumeration _v14_thirdEnumeration _v18_source _v19_middle))
    (_v22_second : (Restriction _v1_F _v5_U _v6_V _v7_W _v8_P _v9_Q _v10_J _v11_ring _v15_middleFirstEnumeration
    _v16_middleSecondEnumeration _v17_middleThirdEnumeration _v19_middle _v20_target)) : (Restriction _v1_F _v2_X _v3_Y _v4_Z
    _v8_P _v9_Q _v10_J _v11_ring _v12_firstEnumeration _v13_secondEnumeration _v14_thirdEnumeration _v18_source _v20_target) :=
  (PSigma.mk (fun (_v23_target : _v8_P) => (fun (_v24_source : _v2_X) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration) (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => ((fun (_v26_middle : _v5_U) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v11_ring ((PSigma.fst _v22_second) _v23_target _v26_middle) ((PSigma.fst _v21_first) _v26_middle _v24_source)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v25_index)))))) (PSigma.mk (fun
    (_v27_target : _v9_Q) => (fun (_v28_source : _v3_Y) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration) (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => ((fun (_v30_middle : _v6_V) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v11_ring ((PSigma.fst (PSigma.snd _v22_second)) _v27_target _v30_middle) ((PSigma.fst (PSigma.snd _v21_first)) _v30_middle
    _v28_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v29_index))))))
    (PSigma.mk (fun (_v31_target : _v10_J) => (fun (_v32_source : _v4_Z) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W _v17_middleThirdEnumeration) (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => ((fun (_v34_middle : _v7_W) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v11_ring ((PSigma.fst (PSigma.snd (PSigma.snd _v22_second))) _v31_target _v34_middle) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_first))) _v34_middle _v32_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W
    _v17_middleThirdEnumeration _v33_index)))))) (fun (_v35_x : _v8_P) => (fun (_v36_y : _v9_Q) => (fun (_v37_z : _v10_J) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W _v17_middleThirdEnumeration) (fun (_v38_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v39_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration))) => (fun (_v40_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v11_ring ((fun (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration))) => ((PSigma.fst _v22_second)
    _v35_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v41_index))) _v38_row) ((fun
    (_v42_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => ((PSigma.fst (PSigma.snd _v22_second)) _v36_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v42_index))) _v39_column)) ((fun
    (_v43_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v22_second))) _v37_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v43_index))) _v40_depth))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.weightedSumThree _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration) ((fun (_v44_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v45_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration))) => ((PSigma.fst _v21_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v44_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration _v45_column)))) _v38_row) ((fun (_v46_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => (fun (_v47_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => ((PSigma.fst (PSigma.snd
    _v21_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v46_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v47_column)))) _v39_column) ((fun (_v48_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (fun (_v49_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v48_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v49_column)))) _v40_depth) (fun (_v50_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v12_firstEnumeration))) => (fun (_v51_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => (fun (_v52_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v14_thirdEnumeration))) => (_v18_source (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration
    _v50_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v51_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v52_depth))))))))))) (fun (_v53_endpoint :
    _v1_F) => (@Eq _v1_F (_v20_target _v35_x _v36_y _v37_z) _v53_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W _v17_middleThirdEnumeration) (fun (_v54_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v55_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration))) => (fun (_v56_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v11_ring ((fun (_v57_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration))) => ((PSigma.fst _v22_second)
    _v35_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v57_index))) _v54_row) ((fun
    (_v58_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => ((PSigma.fst (PSigma.snd _v22_second)) _v36_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v58_index))) _v55_column)) ((fun
    (_v59_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v22_second))) _v37_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v59_index))) _v56_depth)) (_v19_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v54_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v55_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v56_depth))))))) (fun (_v60_endpoint :
    _v1_F) => (@Eq _v1_F (_v20_target _v35_x _v36_y _v37_z) _v60_endpoint)) ((PSigma.snd (PSigma.snd (PSigma.snd _v22_second)))
    _v35_x _v36_y _v37_z) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W _v17_middleThirdEnumeration) (fun (_v61_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v62_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration))) => (fun (_v63_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v11_ring ((fun (_v64_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration))) => ((PSigma.fst _v22_second)
    _v35_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v64_index))) _v61_row) ((fun
    (_v65_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => ((PSigma.fst (PSigma.snd _v22_second)) _v36_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v65_index))) _v62_column)) ((fun
    (_v66_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v22_second))) _v37_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v66_index))) _v63_depth))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.weightedSumThree _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration) ((fun (_v67_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v68_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration))) => ((PSigma.fst _v21_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v67_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration _v68_column)))) _v61_row) ((fun (_v69_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => (fun (_v70_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => ((PSigma.fst (PSigma.snd
    _v21_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v69_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v70_column)))) _v62_column) ((fun (_v71_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (fun (_v72_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v71_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v72_column)))) _v63_depth) (fun (_v73_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v12_firstEnumeration))) => (fun (_v74_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => (fun (_v75_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v14_thirdEnumeration))) => (_v18_source (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration
    _v73_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v74_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v75_depth)))))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree_congr _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W _v17_middleThirdEnumeration) (fun (_v76_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v77_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration))) => (fun (_v78_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v11_ring ((fun (_v79_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration))) => ((PSigma.fst _v22_second)
    _v35_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v79_index))) _v76_row) ((fun
    (_v80_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => ((PSigma.fst (PSigma.snd _v22_second)) _v36_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v80_index))) _v77_column)) ((fun
    (_v81_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v22_second))) _v37_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v81_index))) _v78_depth)) (_v19_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v76_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v77_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v78_depth)))))) (fun (_v82_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v83_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration))) => (fun (_v84_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v11_ring ((fun (_v85_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration))) => ((PSigma.fst _v22_second)
    _v35_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v85_index))) _v82_row) ((fun
    (_v86_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => ((PSigma.fst (PSigma.snd _v22_second)) _v36_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v86_index))) _v83_column)) ((fun
    (_v87_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v22_second))) _v37_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v87_index))) _v84_depth))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.weightedSumThree _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration) ((fun (_v88_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v89_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration))) => ((PSigma.fst _v21_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v88_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration _v89_column)))) _v82_row) ((fun (_v90_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => (fun (_v91_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => ((PSigma.fst (PSigma.snd
    _v21_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v90_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v91_column)))) _v83_column) ((fun (_v92_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (fun (_v93_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v92_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v93_column)))) _v84_depth) (fun (_v94_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v12_firstEnumeration))) => (fun (_v95_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => (fun (_v96_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v14_thirdEnumeration))) => (_v18_source (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration
    _v94_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v95_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v96_depth)))))))))) (fun (_v97_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v98_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration))) => (fun (_v99_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (@Eq.ndrec _v1_F (_v19_middle (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U
    _v15_middleFirstEnumeration _v97_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration
    _v98_column) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v99_depth)) (fun
    (_v100_endpoint : _v1_F) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v11_ring ((fun (_v101_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration))) => ((PSigma.fst _v22_second)
    _v35_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v101_index))) _v97_row) ((fun
    (_v102_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => ((PSigma.fst (PSigma.snd _v22_second)) _v36_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v102_index))) _v98_column)) ((fun
    (_v103_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v22_second))) _v37_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v103_index))) _v99_depth))
    (_v19_middle (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v97_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v98_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v99_depth))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring ((fun (_v104_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => ((PSigma.fst _v22_second) _v35_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U
    _v15_middleFirstEnumeration _v104_index))) _v97_row) ((fun (_v105_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration))) => ((PSigma.fst (PSigma.snd
    _v22_second)) _v36_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v105_index)))
    _v98_column)) ((fun (_v106_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W _v17_middleThirdEnumeration))) => ((PSigma.fst (PSigma.snd
    (PSigma.snd _v22_second))) _v37_z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration
    _v106_index))) _v99_depth)) _v100_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.weightedSumThree
    _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration) ((fun (_v107_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v108_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration))) => ((PSigma.fst _v21_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v107_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration _v108_column)))) _v97_row) ((fun (_v109_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => (fun (_v110_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => ((PSigma.fst (PSigma.snd
    _v21_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v109_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v110_column)))) _v98_column) ((fun
    (_v111_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (fun (_v112_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v111_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v112_column)))) _v99_depth) (fun (_v113_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v12_firstEnumeration))) => (fun (_v114_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => (fun (_v115_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v14_thirdEnumeration))) => (_v18_source (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration
    _v113_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v114_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v115_depth)))))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v21_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v97_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v98_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v99_depth))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.weightedSumThree _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration) (fun (_v116_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v12_firstEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration) (fun (_v117_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring ((fun (_v118_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => ((PSigma.fst _v22_second) _v35_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U
    _v15_middleFirstEnumeration _v118_index))) _v117_index) ((fun (_v119_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration))) => (fun (_v120_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v12_firstEnumeration))) => ((PSigma.fst _v21_first) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U
    _v15_middleFirstEnumeration _v119_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration
    _v120_column)))) _v117_index _v116_sourceIndex))))) (fun (_v121_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y
    _v13_secondEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration) (fun (_v122_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring ((fun (_v123_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => ((PSigma.fst (PSigma.snd _v22_second)) _v36_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v123_index))) _v122_index) ((fun
    (_v124_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => (fun (_v125_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => ((PSigma.fst (PSigma.snd
    _v21_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v124_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v125_column)))) _v122_index
    _v121_sourceIndex))))) (fun (_v126_sourceIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v11_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize
    _v7_W _v17_middleThirdEnumeration) (fun (_v127_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W _v17_middleThirdEnumeration))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v11_ring ((fun (_v128_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v22_second))) _v37_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v128_index))) _v127_index) ((fun
    (_v129_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (fun (_v130_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v129_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v130_column)))) _v127_index
    _v126_sourceIndex))))) (fun (_v131_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration))) => (fun (_v132_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y
    _v13_secondEnumeration))) => (fun (_v133_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration))) => (_v18_source
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration _v131_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v132_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v133_depth))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.weightedSumThree_compose _v1_F _v11_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U _v15_middleFirstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W _v17_middleThirdEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration) (fun (_v134_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => ((PSigma.fst _v22_second) _v35_x (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U
    _v15_middleFirstEnumeration _v134_index))) (fun (_v135_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V _v16_middleSecondEnumeration))) => ((PSigma.fst (PSigma.snd
    _v22_second)) _v36_y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v135_index)))
    (fun (_v136_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize
    _v7_W _v17_middleThirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v22_second))) _v37_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v136_index))) (fun (_v137_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v5_U
    _v15_middleFirstEnumeration))) => (fun (_v138_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v12_firstEnumeration))) => ((PSigma.fst _v21_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v5_U _v15_middleFirstEnumeration _v137_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration _v138_column)))) (fun (_v139_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v6_V
    _v16_middleSecondEnumeration))) => (fun (_v140_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => ((PSigma.fst (PSigma.snd
    _v21_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v6_V _v16_middleSecondEnumeration _v139_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v140_column)))) (fun (_v141_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v7_W
    _v17_middleThirdEnumeration))) => (fun (_v142_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v14_thirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v7_W _v17_middleThirdEnumeration _v141_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v142_column)))) (fun (_v143_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v12_firstEnumeration))) => (fun (_v144_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v13_secondEnumeration))) => (fun (_v145_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v14_thirdEnumeration))) => (_v18_source (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v12_firstEnumeration
    _v143_row) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v13_secondEnumeration _v144_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v14_thirdEnumeration _v145_depth)))))))))))))

def pairCoordinates (_v1_firstSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))) : (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_secondSize)) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize)) (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_secondSize)) (rowMajorEquiv _v1_firstSize _v2_secondSize) _v3_index)

def pairFirst (_v1_firstSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize) :=
  (PSigma.fst (pairCoordinates _v1_firstSize _v2_secondSize _v3_index))

def pairIndex (_v1_firstSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_firstSize)) (_v4_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize
    _v2_secondSize)) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.equivFrom (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize)) (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_secondSize)) (rowMajorEquiv _v1_firstSize _v2_secondSize) (PSigma.mk _v3_first _v4_second))

def pairSecond (_v1_firstSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize) :=
  (PSigma.snd (pairCoordinates _v1_firstSize _v2_secondSize _v3_index))

theorem pair_reconstruct (_v1_firstSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))) : ((pairIndex _v1_firstSize _v2_secondSize
    (pairFirst _v1_firstSize _v2_secondSize _v3_index) (pairSecond _v1_firstSize _v2_secondSize _v3_index)) = _v3_index) :=
  ((And.left (PSigma.snd (PSigma.snd (rowMajorEquiv _v1_firstSize _v2_secondSize)))) _v3_index)

def delta (_v1_R : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_R)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size))
    (_v5_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) : _v1_R :=
  (XMLPrimitives.ifThenElse (finEqual _v3_size _v4_left _v5_right) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring))

theorem delta_spec (_v1_R : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_R)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size))
    (_v5_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) : (And (((_v4_left = _v5_right) → ((delta _v1_R
    _v2_ring _v3_size _v4_left _v5_right) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))) : Prop)
    (((((_v4_left = _v5_right) → False) : Prop) → ((delta _v1_R _v2_ring _v3_size _v4_left _v5_right) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring))) : Prop)) :=
  ((@Bool.rec (fun (_v6_test : Bool) => (((And (((_v6_test = true) → (_v4_left = _v5_right)) : Prop) (((_v4_left = _v5_right) →
    (_v6_test = true)) : Prop)) → (And (((_v4_left = _v5_right) → ((XMLPrimitives.ifThenElse _v6_test
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))) : Prop) (((((_v4_left = _v5_right) →
    False) : Prop) → ((XMLPrimitives.ifThenElse _v6_test (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring))) : Prop))) : Prop)) (fun (_v7_comparison : (And (((false = true) → (_v4_left = _v5_right)) : Prop)
    (((_v4_left = _v5_right) → (false = true)) : Prop))) => (And.intro (fun (_v8_same : (_v4_left = _v5_right)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (@Eq.ndrec Bool false (fun (_v9_boolean : Bool) => (@Bool.rec (fun (_v10_selector : Bool) => Prop) True False
    _v9_boolean)) True.intro true ((And.right _v7_comparison) _v8_same)))) (fun (_v11_distinct : (((_v4_left = _v5_right) → False)
    : Prop)) => rfl))) (fun (_v12_comparison : (And (((true = true) → (_v4_left = _v5_right)) : Prop) (((_v4_left = _v5_right) →
    (true = true)) : Prop))) => (And.intro (fun (_v13_same : (_v4_left = _v5_right)) => rfl) (fun (_v14_distinct : (((_v4_left =
    _v5_right) → False) : Prop)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (_v14_distinct ((And.left _v12_comparison) rfl))))))
    (finEqual _v3_size _v4_left _v5_right)) (finEqual_spec _v3_size _v4_left _v5_right))

abbrev PowerCoordinates (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v4_decode : (∀ (_v3_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length))), (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) _v2_length))) => (PSigma (fun (_v6_encode : (∀ (_v5_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) _v2_length)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length)))) =>
    (And ((∀ (_v7_code : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base _v2_length))), ((_v6_encode (_v4_decode _v7_code)) = _v7_code)) : Prop) (And ((∀ (_v8_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) _v2_length)),
    ((∀ (_v9_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)), (((_v4_decode (_v6_encode _v8_values))
    _v9_position) = (_v8_values _v9_position))) : Prop)) : Prop) ((∀ (_v10_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) _v2_length)),
    ((∀ (_v11_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_base) _v2_length)), ((((∀ (_v12_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)), ((_v10_left
    _v12_position) = (_v11_right _v12_position))) : Prop) → ((_v6_encode _v10_left) = (_v6_encode _v11_right))) : Prop)) : Prop))
    : Prop)))))))

def finPowerStep (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_tail : (PowerCoordinates _v1_base _v2_length)) : (PowerCoordinates
    _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length)) :=
  ((fun (_v7_presentation : (rdpc.MatrixMultiplicationExponent.FiniteData.FinitePresentation
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length)) (fun (_v4_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length))) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length))) => ((∀ (_v6_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length))),
    ((_v4_left _v6_position) = (_v5_right _v6_position))) : Prop)))) => (fun (_v8_coordinates :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Equiv (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_length))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v7_presentation)))) => ((fun (_v9_certificate :
    (PowerCoordinates _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length))) => _v9_certificate) (PSigma.mk
    (fun (_v10_code : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length)))) => ((PSigma.fst (PSigma.snd _v7_presentation))
    ((PSigma.fst _v8_coordinates) _v10_code))) (PSigma.mk (fun (_v11_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_length))) => ((PSigma.fst (PSigma.snd _v8_coordinates)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_presentation)))
    _v11_values))) (And.intro (fun (_v12_code : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_length)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_length))) ((PSigma.fst (PSigma.snd _v8_coordinates)) ((PSigma.fst _v8_coordinates) _v12_code)) (fun (_v13_transported :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length))) ((PSigma.fst (PSigma.snd _v8_coordinates)) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v7_presentation))) ((PSigma.fst (PSigma.snd _v7_presentation)) ((PSigma.fst _v8_coordinates)
    _v12_code)))) _v13_transported)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v7_presentation))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v7_presentation))) ((PSigma.fst (PSigma.snd _v7_presentation)) ((PSigma.fst
    _v8_coordinates) _v12_code))) (fun (_v14_transported : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v7_presentation))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_length))) ((PSigma.fst (PSigma.snd _v8_coordinates)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_presentation))) ((PSigma.fst
    (PSigma.snd _v7_presentation)) ((PSigma.fst _v8_coordinates) _v12_code)))) ((PSigma.fst (PSigma.snd _v8_coordinates))
    _v14_transported))) rfl ((PSigma.fst _v8_coordinates) _v12_code) ((And.left (PSigma.snd (PSigma.snd (PSigma.snd
    _v7_presentation)))) ((PSigma.fst _v8_coordinates) _v12_code))) _v12_code ((And.left (PSigma.snd (PSigma.snd
    _v8_coordinates))) _v12_code))) (And.intro (fun (_v15_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_length))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v7_presentation)) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v7_presentation))) _v15_values) (fun (_v16_transported :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v7_presentation))) => ((∀ (_v17_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length))),
    ((((PSigma.fst (PSigma.snd _v7_presentation)) _v16_transported) _v17_position) = (_v15_values _v17_position))) : Prop))
    ((And.left (And.right (PSigma.snd (PSigma.snd (PSigma.snd _v7_presentation))))) _v15_values) ((PSigma.fst _v8_coordinates)
    ((PSigma.fst (PSigma.snd _v8_coordinates)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_presentation))) _v15_values))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v7_presentation)) ((PSigma.fst _v8_coordinates) ((PSigma.fst
    (PSigma.snd _v8_coordinates)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_presentation))) _v15_values))) (fun (_v18_transported :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v7_presentation))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v7_presentation)) _v18_transported ((PSigma.fst
    _v8_coordinates) ((PSigma.fst (PSigma.snd _v8_coordinates)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_presentation)))
    _v15_values))))) rfl ((PSigma.fst (PSigma.snd (PSigma.snd _v7_presentation))) _v15_values) ((And.right (PSigma.snd (PSigma.snd
    _v8_coordinates))) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_presentation))) _v15_values))))) (fun (_v19_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length))) => (fun (_v20_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length))) => (fun (_v22_pointwise : ((∀ (_v21_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length))),
    ((_v19_left _v21_position) = (_v20_right _v21_position))) : Prop)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v7_presentation)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v7_presentation))) _v19_left) (fun (_v23_transported : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v7_presentation))) => (((PSigma.fst (PSigma.snd _v8_coordinates)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_presentation)))
    _v19_left)) = ((PSigma.fst (PSigma.snd _v8_coordinates)) _v23_transported))) rfl ((PSigma.fst (PSigma.snd (PSigma.snd
    _v7_presentation))) _v20_right) ((And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd _v7_presentation))))) _v19_left
    _v20_right _v22_pointwise)))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.dependentPresentationStep _v2_length (fun
    (_v24_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)) (fun (_v25_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_length)))
    (_v26_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)) (_v27_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)) => (_v26_left = _v27_right))
    (rdpc.MatrixMultiplicationExponent.FiniteData.equalityPresentation (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v1_base)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base _v2_length) _v3_tail)) (rdpc.MatrixMultiplicationExponent.FiniteData.equivCompose
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length) _v1_base)) (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_length))) (rdpc.MatrixMultiplicationExponent.FiniteData.equivCompose (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length)
    _v1_base)) (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)) (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_length) _v1_base) (PSigma.mk (fun (_v28_pair : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_base))) => (PSigma.mk (PSigma.snd _v28_pair) (PSigma.fst _v28_pair))) (PSigma.mk (fun (_v29_pair : (Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length)))) => (PSigma.mk (PSigma.snd _v29_pair) (PSigma.fst
    _v29_pair))) (And.intro (fun (_v30_pair : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_base))) => rfl) (fun (_v31_pair : (Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length)))) =>
    rfl))))) (PSigma.mk (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length)))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base _v2_length))) (And.intro (And.right (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base _v2_length))))) (And.left (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length))))))))))

def finPowerPresentation (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PowerCoordinates _v1_base _v2_length) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (PowerCoordinates _v1_base _v3_length)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.dependentPresentationEmpty (fun (_v4_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)) (fun (_v5_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base)) (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_base)) => (_v6_left = _v7_right)))) (fun (_v8_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v9_induction : (PowerCoordinates _v1_base _v8_previous)) => (finPowerStep _v1_base _v8_previous _v9_induction))) _v2_length)

def finPowerDecode (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_code : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) _v2_length) :=
  ((PSigma.fst (finPowerPresentation _v1_base _v2_length)) _v3_code)

def finPowerEncode (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) _v2_length)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length)) :=
  ((PSigma.fst (PSigma.snd (finPowerPresentation _v1_base _v2_length))) _v3_values)

theorem finPower_code_roundtrip (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_code : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_length))) : ((finPowerEncode _v1_base _v2_length
    (finPowerDecode _v1_base _v2_length _v3_code)) = _v3_code) :=
  ((And.left (PSigma.snd (PSigma.snd (finPowerPresentation _v1_base _v2_length)))) _v3_code)

theorem finPower_encode_respects (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) _v2_length)) (_v4_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) _v2_length))
    (_v6_pointwise : ((∀ (_v5_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)), ((_v3_left _v5_position)
    = (_v4_right _v5_position))) : Prop)) : ((finPowerEncode _v1_base _v2_length _v3_left) = (finPowerEncode _v1_base _v2_length
    _v4_right)) :=
  ((And.right (And.right (PSigma.snd (PSigma.snd (finPowerPresentation _v1_base _v2_length))))) _v3_left _v4_right _v6_pointwise)

theorem sum_diagonal_factor (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_size
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size))
    (_v5_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_size)) : ((_v5_values _v4_term) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_size (fun (_v6_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_values _v6_coordinate) (delta _v1_F _v2_ring _v3_size _v4_term _v6_coordinate))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_size (fun (_v7_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_values _v7_coordinate) (delta _v1_F _v2_ring _v3_size _v4_term _v7_coordinate)))) (fun (_v8_endpoint : _v1_F) =>
    (@Eq _v1_F _v8_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_size (fun (_v9_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_values _v9_coordinate) (delta _v1_F _v2_ring _v3_size _v4_term _v9_coordinate)))))) rfl (_v5_values _v4_term)
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values _v4_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v10_factor : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_size (fun (_v11_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_values _v11_coordinate) (delta _v1_F _v2_ring _v3_size _v4_term _v11_coordinate)))) _v10_factor)) (@Eq.ndrec
    _v1_F (delta _v1_F _v2_ring _v3_size _v4_term _v4_term) (fun (_v12_diagonalValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_size (fun (_v13_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_values _v13_coordinate) (delta _v1_F _v2_ring _v3_size _v4_term _v13_coordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values _v4_term) _v12_diagonalValue)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_single _v1_F _v2_ring _v3_size _v4_term (fun (_v14_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_values _v14_coordinate) (delta _v1_F _v2_ring _v3_size _v4_term _v14_coordinate))) (fun (_v15_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (fun (_v16_different : (((_v15_coordinate = _v4_term) → False)
    : Prop)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun (_v17_diagonalValue :
    _v1_F) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values _v15_coordinate)
    _v17_diagonalValue) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring (_v5_values _v15_coordinate)) (delta _v1_F _v2_ring
    _v3_size _v4_term _v15_coordinate) (@Eq.ndrec _v1_F (delta _v1_F _v2_ring _v3_size _v4_term _v15_coordinate) (fun
    (_v18_endpoint : _v1_F) => (@Eq _v1_F _v18_endpoint (delta _v1_F _v2_ring _v3_size _v4_term _v15_coordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) ((And.right (delta_spec _v1_F _v2_ring _v3_size _v4_term
    _v15_coordinate)) (fun (_v19_equalCoordinates : (_v4_term = _v15_coordinate)) => (_v16_different (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size) _v4_term (fun (_v20_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_size) _v20_endpoint _v4_term)) rfl _v15_coordinate _v19_equalCoordinates)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) ((And.left (delta_spec _v1_F _v2_ring _v3_size _v4_term
    _v4_term)) rfl)) (_v5_values _v4_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring (_v5_values
    _v4_term))))

theorem sum_weightedDelta (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_size)) (_v5_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_size (fun (_v6_weightedIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v4_weights _v6_weightedIndex) (delta _v1_F _v2_ring _v3_size _v5_basis _v6_weightedIndex)))) = (_v4_weights
    _v5_basis)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_weights _v5_basis) (delta _v1_F
    _v2_ring _v3_size _v5_basis _v5_basis)) (fun (_v7_substitute : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_size (fun (_v8_weightedIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v4_weights _v8_weightedIndex) (delta _v1_F _v2_ring _v3_size _v5_basis _v8_weightedIndex)))) _v7_substitute))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_single _v1_F _v2_ring _v3_size _v5_basis (fun (_v9_weightedIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v4_weights _v9_weightedIndex) (delta _v1_F _v2_ring _v3_size _v5_basis _v9_weightedIndex))) (fun
    (_v10_differentIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (fun (_v11_differentFromBasis :
    (((_v10_differentIndex = _v5_basis) → False) : Prop)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v4_weights _v10_differentIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v12_substitute : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_weights
    _v10_differentIndex) (delta _v1_F _v2_ring _v3_size _v5_basis _v10_differentIndex)) _v12_substitute)) (@Eq.ndrec _v1_F (delta
    _v1_F _v2_ring _v3_size _v5_basis _v10_differentIndex) (fun (_v13_substitute : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_weights _v10_differentIndex) (delta _v1_F _v2_ring
    _v3_size _v5_basis _v10_differentIndex)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_weights
    _v10_differentIndex) _v13_substitute))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) ((And.right
    (delta_spec _v1_F _v2_ring _v3_size _v5_basis _v10_differentIndex)) (fun (_v14_basisToOther : (_v5_basis =
    _v10_differentIndex)) => (_v11_differentFromBasis (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)
    _v5_basis (fun (_v15_substitute : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size) _v15_substitute _v5_basis)) rfl _v10_differentIndex
    _v14_basisToOther))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring (_v4_weights _v10_differentIndex)))))) (_v4_weights
    _v5_basis) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_weights _v5_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v16_substitute : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_weights _v5_basis) (delta _v1_F _v2_ring _v3_size
    _v5_basis _v5_basis)) _v16_substitute)) (@Eq.ndrec _v1_F (delta _v1_F _v2_ring _v3_size _v5_basis _v5_basis) (fun
    (_v17_substitute : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_weights
    _v5_basis) (delta _v1_F _v2_ring _v3_size _v5_basis _v5_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v4_weights _v5_basis) _v17_substitute))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    ((And.left (delta_spec _v1_F _v2_ring _v3_size _v5_basis _v5_basis)) rfl)) (_v4_weights _v5_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring (_v4_weights _v5_basis))))

theorem finPower_array_roundtrip (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_base) _v2_length)) (_v4_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)) : (((finPowerDecode _v1_base _v2_length (finPowerEncode
    _v1_base _v2_length _v3_values)) _v4_position) = (_v3_values _v4_position)) :=
  ((And.left (And.right (PSigma.snd (PSigma.snd (finPowerPresentation _v1_base _v2_length))))) _v3_values _v4_position)

abbrev RankAtMost (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v6_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v7_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Prop :=
  (Exists (fun (_v9_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v8_argument : _v2_X), _v1_F) _v7_rankBound))
    => (Exists (fun (_v11_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v10_argument : _v3_Y), _v1_F)
    _v7_rankBound)) => (Exists (fun (_v13_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v12_argument : _v4_Z),
    _v1_F) _v7_rankBound)) => ((∀ (_v14_x : _v2_X), ((∀ (_v15_y : _v3_Y), ((∀ (_v16_z : _v4_Z), ((_v6_tensor _v14_x _v15_y _v16_z)
    = ((sumRankOne _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v7_rankBound _v9_first _v11_second _v13_third) _v14_x _v15_y _v16_z))) :
    Prop)) : Prop)) : Prop)))))))

theorem rankAtMost_of_decomposition (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v6_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v7_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_decomposition : (RankDecomposition _v1_F _v2_X _v3_Y _v4_Z _v5_ring
    _v6_tensor _v7_rankBound)) : (RankAtMost _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor _v7_rankBound) :=
  (Exists.intro (PSigma.fst _v8_decomposition) (Exists.intro (PSigma.fst (PSigma.snd _v8_decomposition)) (Exists.intro (PSigma.fst
    (PSigma.snd (PSigma.snd _v8_decomposition))) (PSigma.snd (PSigma.snd (PSigma.snd _v8_decomposition))))))

theorem rankAtMost_iff_decomposition_exists (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v6_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v7_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (And (((RankAtMost _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor
    _v7_rankBound) → (Exists (fun (_v8_witness : (RankDecomposition _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor _v7_rankBound)) =>
    True))) : Prop) (((Exists (fun (_v9_witness : (RankDecomposition _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor _v7_rankBound))
    => True)) → (RankAtMost _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor _v7_rankBound)) : Prop)) :=
  (And.intro (fun (_v10_bound : (RankAtMost _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor _v7_rankBound)) => (Exists.elim _v10_bound
    (fun (_v12_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v11_argument : _v2_X), _v1_F) _v7_rankBound)) =>
    (fun (_v17_secondExists : (Exists (fun (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v13_argument :
    _v3_Y), _v1_F) _v7_rankBound)) => (Exists (fun (_v16_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀
    (_v15_argument : _v4_Z), _v1_F) _v7_rankBound)) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorEq _v1_F _v2_X _v3_Y
    _v4_Z _v6_tensor (sumRankOne _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v7_rankBound _v12_first _v14_second _v16_third))))))) =>
    (Exists.elim _v17_secondExists (fun (_v19_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v18_argument :
    _v3_Y), _v1_F) _v7_rankBound)) => (fun (_v22_thirdExists : (Exists (fun (_v21_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v20_argument : _v4_Z), _v1_F) _v7_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorEq _v1_F _v2_X _v3_Y _v4_Z _v6_tensor (sumRankOne _v1_F _v2_X _v3_Y _v4_Z
    _v5_ring _v7_rankBound _v12_first _v19_second _v21_third))))) => (Exists.elim _v22_thirdExists (fun (_v24_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (∀ (_v23_argument : _v4_Z), _v1_F) _v7_rankBound)) => (fun (_v25_correct :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorEq _v1_F _v2_X _v3_Y _v4_Z _v6_tensor (sumRankOne _v1_F _v2_X _v3_Y _v4_Z
    _v5_ring _v7_rankBound _v12_first _v19_second _v24_third))) => (Exists.intro (PSigma.mk _v12_first (PSigma.mk _v19_second
    (PSigma.mk _v24_third _v25_correct))) True.intro))))))))))) (fun (_v27_existsWitness : (Exists (fun (_v26_witness :
    (RankDecomposition _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor _v7_rankBound)) => True))) => (Exists.elim _v27_existsWitness
    (fun (_v28_witness : (RankDecomposition _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor _v7_rankBound)) => (fun (_v29_unit : True)
    => (Exists.intro (PSigma.fst _v28_witness) (Exists.intro (PSigma.fst (PSigma.snd _v28_witness)) (Exists.intro (PSigma.fst
    (PSigma.snd (PSigma.snd _v28_witness))) (PSigma.snd (PSigma.snd (PSigma.snd _v28_witness)))))))))))

end rdpc.MatrixMultiplicationExponent.TensorCalculus

end
