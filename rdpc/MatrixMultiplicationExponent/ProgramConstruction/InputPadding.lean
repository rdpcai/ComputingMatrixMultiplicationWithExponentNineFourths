import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding

abbrev PrefixLayout (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_small :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v6_include : (∀ (_v5_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_large))) => (PSigma (fun (_v8_lookup : (∀ (_v7_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_large)), (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))))) => (And ((∀ (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)), ((_v8_lookup (_v6_include _v9_index)) = (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v9_index)))) : Prop) ((∀ (_v10_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_small)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_large (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_large)) => (xmlSumElim%
    ((fun (_v12_outside : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v10_values)
    ((_v8_lookup _v11_index))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_small _v10_values))) :
    Prop))))))

def paddingDifference (_v1_small : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_large :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (∀ (_v4_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (fun
    (_v5_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v5_large) (fun (_v6_small :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previous : (∀ (_v7_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v9_large :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (_v8_previous (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v9_large))))) _v1_small) _v2_large)

theorem padding_width (_v1_small : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_large :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_included : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v1_small _v2_large)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_small (paddingDifference _v1_small _v2_large))
    = _v2_large) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.rec (fun (_v4_small : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_included :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_small _v5_large)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_small (paddingDifference _v4_small _v5_large)) = _v5_large)) (fun
    (_v7_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    _v7_large)) (fun (_v8_small : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_large :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_included : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v8_small _v9_large)) => (fun (_v11_previous : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_small (paddingDifference
    _v8_small _v9_large)) = _v9_large)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_small
    (paddingDifference _v8_small _v9_large))) (fun (_v12_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_small) (paddingDifference _v8_small _v9_large)) _v12_endpoint))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v8_small (paddingDifference _v8_small _v9_large))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_large) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_small (paddingDifference _v8_small _v9_large)) (fun (_v13_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_small
    (paddingDifference _v8_small _v9_large))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_endpoint))) rfl
    _v9_large _v11_previous)))))) _v1_small _v2_large _v3_included)

def prefixLayout (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_small :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_included
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_small _v4_large)) : (PrefixLayout _v1_F _v2_ring _v3_small
    _v4_large) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small) (fun (_v6_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PrefixLayout _v1_F
    _v2_ring _v3_small _v6_endpoint)) (PSigma.mk (fun (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (paddingDifference _v3_small _v4_large) _v3_small (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v7_index)))) (PSigma.mk (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun (_v9_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (paddingDifference _v3_small _v4_large))) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))
    (Unit.unit)))) ((fun (_v10_retained : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v10_retained))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (paddingDifference _v3_small _v4_large) _v3_small _v8_index))))
    (And.intro (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (@Eq.ndrec (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (paddingDifference _v3_small _v4_large) _v3_small ((fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_small)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (paddingDifference _v3_small _v4_large) _v3_small
    (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v12_index)))) _v11_index)) (fun (_v13_endpoint :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)))) => ((xmlSumElim% ((fun (_v14_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large))) => (xmlSumInl% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (Unit.unit)))) ((fun (_v15_retained :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v15_retained))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (paddingDifference _v3_small _v4_large) _v3_small ((fun (_v16_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (paddingDifference _v3_small _v4_large) _v3_small (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (paddingDifference _v3_small _v4_large))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v16_index))))
    _v11_index)))) = (xmlSumElim% ((fun (_v17_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference
    _v3_small _v4_large))) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (Unit.unit))))
    ((fun (_v18_retained : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v18_retained)))) (_v13_endpoint)))) rfl (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v11_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin (paddingDifference _v3_small _v4_large) _v3_small (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v11_index))))) (fun (_v19_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_small)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_small _v19_values)) (fun
    (_v20_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference _v3_small _v4_large) _v3_small) (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun (_v22_outside : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v19_values) (((fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun (_v24_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (paddingDifference _v3_small _v4_large))) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))
    (Unit.unit)))) ((fun (_v25_retained : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v25_retained))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (paddingDifference _v3_small _v4_large) _v3_small _v23_index))))
    _v21_index))))) _v20_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (paddingDifference _v3_small _v4_large) (fun (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (paddingDifference _v3_small _v4_large))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun
    (_v27_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference _v3_small _v4_large) _v3_small) (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun (_v29_outside : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v19_values) (((fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun (_v31_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (paddingDifference _v3_small _v4_large))) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))
    (Unit.unit)))) ((fun (_v32_retained : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v32_retained))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (paddingDifference _v3_small _v4_large) _v3_small _v30_index))))
    _v28_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v27_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_small _v19_values)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (paddingDifference _v3_small _v4_large) _v3_small) (fun (_v33_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun
    (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v19_values)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (paddingDifference _v3_small _v4_large) _v3_small _v33_index)))))
    (fun (_v35_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference _v3_small _v4_large) _v3_small) (fun (_v36_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun (_v37_outside : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v19_values) (((fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun (_v39_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (paddingDifference _v3_small _v4_large))) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))
    (Unit.unit)))) ((fun (_v40_retained : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v40_retained))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (paddingDifference _v3_small _v4_large) _v3_small _v38_index))))
    _v36_index))))) _v35_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference _v3_small _v4_large) _v3_small) (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun (_v42_outside : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v19_values) (((fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference
    _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun (_v44_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (paddingDifference _v3_small _v4_large))) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))
    (Unit.unit)))) ((fun (_v45_retained : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v45_retained))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (paddingDifference _v3_small _v4_large) _v3_small _v43_index))))
    _v41_index)))) (fun (_v46_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference _v3_small _v4_large) _v3_small))) => (xmlSumElim% ((fun
    (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v19_values)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (paddingDifference _v3_small _v4_large) _v3_small _v46_index))))
    (fun (_v48_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (paddingDifference _v3_small _v4_large) _v3_small))) => (xmlSumRec% ((fun (_v51_part : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)))) => ((xmlSumElim% ((fun (_v52_outside : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v19_values) ((xmlSumElim% ((fun (_v53_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large))) => (xmlSumInl% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (Unit.unit)))) ((fun (_v54_retained :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v54_retained)))) (_v51_part)))) = (xmlSumElim% ((fun
    (_v55_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v19_values) (_v51_part)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (paddingDifference _v3_small _v4_large) _v3_small _v48_index))
    ((fun (_v49_outside : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large))) => rfl))
    ((fun (_v50_inside : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => rfl)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (paddingDifference _v3_small _v4_large) (fun (_v56_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (paddingDifference _v3_small _v4_large))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_small _v19_values))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finSumSplit _v1_F _v2_ring (paddingDifference _v3_small _v4_large)
    _v3_small (fun (_v57_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (paddingDifference _v3_small _v4_large))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v19_values))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_const_zero _v1_F _v2_ring (paddingDifference _v3_small _v4_large)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_small _v19_values)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v3_small _v19_values))))))) _v4_large (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_small (paddingDifference _v3_small _v4_large)) (fun (_v58_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (paddingDifference _v3_small _v4_large) _v3_small) _v58_endpoint))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (paddingDifference _v3_small _v4_large) _v3_small) _v4_large
    (padding_width _v3_small _v4_large _v5_included)))

def prefixLookup (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_small :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_included
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_small _v4_large)) (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_large)) : (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) :=
  ((PSigma.fst (PSigma.snd (prefixLayout _v1_F _v2_ring _v3_small _v4_large _v5_included))) _v6_index)

def matrixInputLookup (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_largerRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_largerInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_largerColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rowsIncluded : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v3_rows _v6_largerRows)) (_v10_innerIncluded : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_inner
    _v7_largerInner)) (_v11_columnsIncluded : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_columns _v8_largerColumns))
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v6_largerRows _v7_largerInner _v8_largerColumns))) : (xmlCoproduct% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))) :=
  (xmlSumElim% ((fun (_v13_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v7_largerInner)) =>
    (xmlSumElim% ((fun (_v14_outside : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v15_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v16_outside : Unit) => (xmlSumInl%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v17_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v15_first _v17_second)))))
    ((prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner _v10_innerIncluded (PSigma.snd _v13_leftPosition)))))) ((prefixLookup
    _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsIncluded (PSigma.fst _v13_leftPosition)))))) ((fun (_v18_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_largerInner _v8_largerColumns)) => (xmlSumElim% ((fun (_v19_outside :
    Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v20_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumElim% ((fun (_v21_outside : Unit) => (xmlSumInl%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v22_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns))
    => (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v20_first _v22_second)))))
    ((prefixLookup _v1_F _v2_ring _v5_columns _v8_largerColumns _v11_columnsIncluded (PSigma.snd _v18_rightPosition))))))
    ((prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner _v10_innerIncluded (PSigma.fst _v18_rightPosition))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_largerRows _v7_largerInner _v8_largerColumns)
    _v12_index)))

def paddingGate (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_oldInputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_newInputs : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_registers : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_lookup : (∀ (_v5_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_oldInputs)), (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_newInputs))))) (_v7_gate :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v1_constants _v2_oldInputs _v4_registers)) : (PSigma (fun
    (_v8_translated : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v4_registers)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v4_registers _v8_translated) = (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost
    _v1_constants _v2_oldInputs _v4_registers _v7_gate)))) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.dttRec_Gate _v1_constants _v2_oldInputs _v4_registers (fun (_v9_gate :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v1_constants _v2_oldInputs _v4_registers)) => (PSigma (fun
    (_v10_translated : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v4_registers)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v4_registers _v10_translated) = (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost
    _v1_constants _v2_oldInputs _v4_registers _v9_gate))))) (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_constants)) => (PSigma.mk ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v4_registers)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_constants _v11_index)) rfl)) (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_oldInputs)) => (xmlSumElim% ((fun (_v13_outside : Unit) => (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v4_registers) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_constants)) rfl)))
    ((fun (_v14_inside : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_newInputs)) => (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v4_registers) _v14_inside) rfl))) ((_v6_lookup _v12_index)))) (fun (_v15_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_registers)) => (fun (_v16_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_registers)) => (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v4_registers) _v15_left _v16_right) rfl))) (fun (_v17_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_registers)) => (fun (_v18_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_registers)) => (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v4_registers) _v17_left _v18_right) rfl))) (fun (_v19_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_registers)) => (fun (_v20_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_registers)) => (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v4_registers) _v19_left _v20_right) rfl))) _v7_gate)

def paddingProgram (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_oldInputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_newInputs : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_registers : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_lookup : (∀ (_v5_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_oldInputs)), (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_newInputs))))) (_v7_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_oldInputs _v4_registers)) : (PSigma
    (fun (_v8_translated : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v4_registers)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v4_registers _v8_translated) = (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_oldInputs _v4_registers _v7_program)))) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.rec _v1_constants _v2_oldInputs (fun (_v9_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_oldInputs _v9_count)) => (PSigma (fun
    (_v11_translated : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v9_count)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v9_count _v11_translated) = (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_oldInputs _v9_count _v10_program))))) (PSigma.mk
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs) rfl) (fun (_v12_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_previous :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_oldInputs _v12_count)) => (fun
    (_v14_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v1_constants _v2_oldInputs _v12_count)) => (fun
    (_v16_translation : (PSigma (fun (_v15_translated : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v12_count)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v12_count _v15_translated) = (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_oldInputs _v12_count _v13_previous))))) => ((fun (_v18_gateTranslation : (PSigma (fun (_v17_translated :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v12_count)) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v12_count _v17_translated) =
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v1_constants _v2_oldInputs _v12_count _v14_gate))))) =>
    (PSigma.mk ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs) _v12_count (PSigma.fst _v16_translation)
    (PSigma.fst _v18_gateTranslation)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_oldInputs _v12_count _v13_previous) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v12_count (PSigma.fst
    _v18_gateTranslation))) (fun (_v19_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v12_count (PSigma.fst _v16_translation))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v12_count (PSigma.fst _v18_gateTranslation))) _v19_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v12_count (PSigma.fst _v16_translation))
    (fun (_v20_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v12_count (PSigma.fst _v16_translation))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v12_count (PSigma.fst _v18_gateTranslation))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v20_endpoint (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v12_count (PSigma.fst
    _v18_gateTranslation))))) rfl (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_oldInputs
    _v12_count _v13_previous) (PSigma.snd _v16_translation)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_oldInputs _v12_count _v13_previous)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v1_constants _v2_oldInputs _v12_count _v14_gate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_constants) _v3_newInputs _v12_count (PSigma.fst
    _v18_gateTranslation)) (fun (_v21_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_oldInputs _v12_count _v13_previous)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_constants) _v3_newInputs _v12_count (PSigma.fst _v18_gateTranslation))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_oldInputs _v12_count _v13_previous)
    _v21_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v1_constants _v2_oldInputs _v12_count
    _v14_gate) (PSigma.snd _v18_gateTranslation))))) (paddingGate _v1_constants _v2_oldInputs _v3_newInputs _v12_count _v6_lookup
    _v14_gate)))))) _v4_registers _v7_program)

def prefixInclude (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_small :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_included
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_small _v4_large)) (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_large)
    :=
  ((PSigma.fst (prefixLayout _v1_F _v2_ring _v3_small _v4_large _v5_included)) _v6_index)

theorem prefixLookup_include (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_small : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_included : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_small _v4_large)) (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) : ((prefixLookup _v1_F _v2_ring _v3_small _v4_large _v5_included
    (prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included _v6_index)) = (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v6_index))) :=
  ((And.left (PSigma.snd (PSigma.snd (prefixLayout _v1_F _v2_ring _v3_small _v4_large _v5_included)))) _v6_index)

theorem prefix_sum (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_small :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_included
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_small _v4_large)) (_v6_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_small)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_large (fun (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_large)) => (xmlSumElim% ((fun
    (_v8_outside : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v6_values) ((prefixLookup
    _v1_F _v2_ring _v3_small _v4_large _v5_included _v7_index))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_small _v6_values)) :=
  ((And.right (PSigma.snd (PSigma.snd (prefixLayout _v1_F _v2_ring _v3_small _v4_large _v5_included)))) _v6_values)

theorem dualAddRightCancel (_v1_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_second :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_common : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_equalTotals : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_first _v3_common) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_second _v3_common))) : (_v1_first = _v2_second) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_first _v5_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_second _v5_index)) → (_v1_first = _v2_second)) : Prop)) (fun (_v6_same :
    (_v1_first = _v2_second)) => _v6_same) (fun (_v7_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v8_induction : ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_first _v7_previous) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_second _v7_previous)) → (_v1_first = _v2_second)) : Prop)) => (fun
    (_v9_sameTotals : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previous)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_second (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previous)))) => (_v8_induction
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_injective (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_first
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_second _v7_previous) _v9_sameTotals))))) _v3_common)
    _v4_equalTotals)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding

end
