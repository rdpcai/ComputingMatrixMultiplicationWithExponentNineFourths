import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.FiniteData.Division
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension

def predecessor (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v3_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v4_unused : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    _v3_previous)) _v1_bound)

def liftAroundHead (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_tailMapping : (∀ (_v2_smallIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v1_length))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length))) (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_length)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_length)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v5_motiveBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_motiveIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_motiveBound)) => (∀ (_v8_mapping : (∀ (_v7_smallIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor
    _v5_motiveBound))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_motiveBound))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_motiveBound))))
    (fun (_v9_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_mapping : (∀ (_v10_smallIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previous)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previous)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous)))) (fun (_v12_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_tail : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_previous)) => (fun (_v16_recursion : (∀ (_v15_mapping : (∀ (_v14_smallIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v12_previous))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previous)))) => (fun (_v18_mapping : (∀ (_v17_smallIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previous)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previous)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previous) (_v18_mapping _v13_tail)))))) _v1_length _v4_index)
    _v3_tailMapping)

def finOmit (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_pivot :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (predecessor _v1_length))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v4_motiveBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_motiveIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_motiveBound)) => (∀ (_v6_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v4_motiveBound))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_motiveBound))) (fun (_v7_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_previous)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v7_previous _v8_input))) (fun (_v9_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_tail : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v9_previous)) => (fun (_v12_recursion : (∀ (_v11_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor
    _v9_previous))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous))) => (fun (_v13_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => (liftAroundHead _v9_previous _v12_recursion
    _v13_input))))) _v1_length _v2_pivot) _v3_index)

def matrixProductEntry (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_width)
    _v3_size)) (_v6_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_size) _v4_width)) (_v7_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) (_v8_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_size)) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_width (fun (_v9_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_left _v7_row _v9_middle) (_v6_right _v9_middle _v8_column))))

abbrev MatrixProductIdentity (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_width) _v3_dimension)) (_v6_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_dimension)
    _v4_width)) : Prop :=
  (And ((∀ (_v7_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)), ((matrixProductEntry _v1_F _v2_ring
    _v3_dimension _v4_width _v5_left _v6_right _v7_row _v7_row) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) : Prop) ((∀ (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)), ((∀ (_v9_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)), (((((_v8_row = _v9_column) → False) : Prop) →
    ((matrixProductEntry _v1_F _v2_ring _v3_dimension _v4_width _v5_left _v6_right _v8_row _v9_column) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop)) : Prop)) : Prop))

def rightPivotCorrection (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_width))) (_v6_pivot : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) (_v7_unit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_right _v6_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_size)))) (_v8_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_size)))
    (_v9_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_width))) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_right _v9_middle _v8_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_right _v9_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_size))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v5_right _v6_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_size)) _v7_unit) (_v5_right _v6_pivot _v8_column)))))

theorem sumLiftAroundHead (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_length
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_finiteWitness : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_length)) (_v5_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) (_v7_mapping : (∀ (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v3_length))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length))) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_values
    (liftAroundHead _v3_length _v7_mapping _v8_index)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (_v5_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (predecessor _v3_length) (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v3_length))) => (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length (_v7_mapping _v9_index))))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v10_motiveBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_motiveWitness : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v10_motiveBound)) => ((∀ (_v12_motiveValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_motiveBound))), ((∀ (_v14_motiveMapping : (∀ (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v10_motiveBound))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_motiveBound))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v10_motiveBound (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_motiveBound)) =>
    (_v12_motiveValues (liftAroundHead _v10_motiveBound _v14_motiveMapping _v15_index)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v12_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_motiveBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (predecessor _v10_motiveBound) (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v10_motiveBound))) => (_v12_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_motiveBound (_v14_motiveMapping _v16_index)))))))) : Prop)) :
    Prop)) (fun (_v17_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v18_motiveValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previous)))) => (fun (_v20_motiveMapping : (∀ (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previous)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previous)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_F _v2_ring _v17_previous (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previous))) =>
    (_v18_motiveValues (liftAroundHead (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previous) _v20_motiveMapping
    _v21_index))))))) (fun (_v22_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v23_tail :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v22_previous)) => (fun (_v29_unused : ((∀ (_v24_motiveValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v22_previous))), ((∀ (_v26_motiveMapping : (∀ (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor
    _v22_previous))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v22_previous))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v22_previous (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v22_previous)) => (_v24_motiveValues (liftAroundHead _v22_previous
    _v26_motiveMapping _v27_index)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v24_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v22_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (predecessor _v22_previous) (fun (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor
    _v22_previous))) => (_v24_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v22_previous
    (_v26_motiveMapping _v28_index)))))))) : Prop)) : Prop)) => (fun (_v30_motiveValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous)))) => (fun (_v32_motiveMapping : (∀ (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v22_previous)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v22_previous)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_F _v2_ring _v22_previous (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous))) =>
    (_v30_motiveValues (liftAroundHead (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous) _v32_motiveMapping
    _v33_index))))))))) _v3_length _v4_finiteWitness) _v5_values _v7_mapping)

theorem sumFinOmit (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_pivot : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length))
    (_v5_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length _v5_values) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v5_values _v4_pivot)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (predecessor _v3_length) (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v3_length))) => (_v5_values (finOmit _v3_length _v4_pivot
    _v6_index)))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v7_motiveBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_motiveWitness : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_motiveBound)) => ((∀ (_v9_motiveValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_motiveBound)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_motiveBound _v9_motiveValues) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v9_motiveValues _v8_motiveWitness)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (predecessor _v7_motiveBound) (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v7_motiveBound))) => (_v9_motiveValues (finOmit
    _v7_motiveBound _v8_motiveWitness _v10_index))))))) : Prop)) (fun (_v11_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_motiveValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previous))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_F _v2_ring _v11_previous
    _v12_motiveValues))) (fun (_v13_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_tail :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) => (fun (_v17_induction : ((∀ (_v15_motiveValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v13_previous)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v13_previous _v15_motiveValues) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v15_motiveValues _v14_tail)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (predecessor _v13_previous) (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v13_previous))) => (_v15_motiveValues (finOmit _v13_previous
    _v14_tail _v16_index))))))) : Prop)) => (fun (_v18_motiveValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previous))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (predecessor _v13_previous) (fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor
    _v13_previous))) => ((fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) =>
    (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v20_index))) (finOmit _v13_previous
    _v14_tail _v19_index)))))) (fun (_v21_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previous) _v18_motiveValues) _v21_nextValue))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (predecessor _v13_previous) (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v13_previous))) => ((fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) => (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v23_index))) (finOmit _v13_previous _v14_tail
    _v22_index)))))) (fun (_v24_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previous) _v18_motiveValues) _v24_nextValue)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v13_previous (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) =>
    (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v25_index))))) (fun (_v26_nextValue
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previous) _v18_motiveValues) _v26_nextValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_F _v2_ring _v13_previous _v18_motiveValues)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (predecessor _v13_previous) (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v13_previous))) => ((fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) => (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v28_index))) (finOmit _v13_previous _v14_tail
    _v27_index)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v13_previous (fun
    (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) => (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v29_index)))) (fun (_v30_replacement : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v13_previous (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) =>
    (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v31_index)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) _v30_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (predecessor _v13_previous) (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v13_previous))) => ((fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) => (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v33_index))) (finOmit _v13_previous _v14_tail
    _v32_index))))) (_v17_induction (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) =>
    (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v34_index))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (predecessor _v13_previous) (fun (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor
    _v13_previous))) => ((fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) =>
    (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v36_index))) (finOmit _v13_previous
    _v14_tail _v35_index)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_left_comm _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (predecessor _v13_previous) (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v13_previous))) => ((fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) => (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v38_index))) (finOmit _v13_previous _v14_tail
    _v37_index)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v13_previous (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previous)))) => (_v18_motiveValues (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail) _v39_index))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (predecessor _v13_previous) (fun (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor
    _v13_previous))) => ((fun (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) =>
    (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v41_index))) (finOmit _v13_previous
    _v14_tail _v40_index))))) (fun (_v42_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (predecessor _v13_previous) (fun (_v43_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor
    _v13_previous))) => ((fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) =>
    (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v44_index))) (finOmit _v13_previous
    _v14_tail _v43_index)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail)) _v42_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v13_previous (fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previous)))) => (_v18_motiveValues (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail) _v45_index)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v13_previous (fun (_v46_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previous)))) => (_v18_motiveValues (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail) _v46_index)))) (fun (_v47_other : _v1_F) =>
    (@Eq _v1_F _v47_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v13_previous (fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previous)))) => (_v18_motiveValues (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v14_tail) _v48_index)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v18_motiveValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (predecessor _v13_previous) (fun (_v49_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor
    _v13_previous))) => ((fun (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previous)) =>
    (_v18_motiveValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previous _v50_index))) (finOmit _v13_previous
    _v14_tail _v49_index))))) (sumLiftAroundHead _v1_F _v2_ring _v13_previous _v14_tail _v18_motiveValues (fun (_v51_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (predecessor _v13_previous))) => (finOmit _v13_previous _v14_tail
    _v51_index)))))))))) _v3_length _v4_pivot) _v5_values)

theorem pivotEliminatedEntry (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_dimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension))) (_v6_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_width))) (_v7_pivot : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) (_v8_pivotUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))) (_v9_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) (_v10_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) (_v11_leadingEntryZero : ((matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_width) _v5_left _v6_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)))) : ((matrixProductEntry _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    _v3_dimension _v4_width (fun (_v12_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (fun
    (_v13_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v12_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v13_middle)))) (fun (_v14_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v15_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (rightPivotCorrection _v1_F _v2_field _v3_dimension
    _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v15_column)
    (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v14_middle)))) _v9_row _v10_column) =
    (matrixProductEntry _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_width) _v5_left _v6_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v16_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v16_middle) (_v6_right
    _v16_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field))) (fun (_v17_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_width (fun (_v18_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v18_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v18_middle))))) _v17_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v19_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v19_middle) (_v6_right
    _v19_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v20_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v20_middle) (_v6_right
    _v20_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))))) (fun (_v21_nextValue : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_width (fun (_v22_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v22_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v22_middle))))) _v21_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v23_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v23_middle) (_v6_right _v23_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) ((fun (_v24_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v24_middle) (_v6_right
    _v24_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))) _v23_middle)))) (fun (_v25_nextValue :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_width (fun (_v26_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v26_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v26_middle))))) _v25_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v27_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v27_middle)
    (rightPivotCorrection _v1_F _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column) _v27_middle)))) (fun (_v28_nextValue :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_width (fun (_v29_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v29_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v29_middle))))) _v28_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v30_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v30_middle)
    (rightPivotCorrection _v1_F _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column) _v30_middle)))) (fun (_v31_other : _v1_F)
    => (@Eq _v1_F _v31_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v32_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v32_middle)
    (rightPivotCorrection _v1_F _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column) _v32_middle)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v4_width (fun (_v33_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v33_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v33_middle))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_width (fun (_v34_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v34_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v34_middle)))))) (fun (_v35_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v36_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v36_middle)
    (rightPivotCorrection _v1_F _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column) _v36_middle)))) _v35_nextValue)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v7_pivot) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) _v7_pivot)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_width (fun (_v37_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v37_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v37_middle)))))) (fun (_v38_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v39_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v39_middle)
    (rightPivotCorrection _v1_F _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column) _v39_middle)))) _v38_nextValue))
    (sumFinOmit _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot (fun (_v40_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v40_middle)
    (rightPivotCorrection _v1_F _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column) _v40_middle))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v4_width (fun (_v41_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v41_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v41_middle)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v7_pivot) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) _v7_pivot)) (fun (_v42_replacement : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v7_pivot) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) _v7_pivot)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_width (fun (_v43_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v43_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v43_middle)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v42_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v4_width (fun (_v44_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v44_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v44_middle)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v7_pivot)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field))) (fun (_v45_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v7_pivot) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) _v7_pivot)) _v45_nextValue)) (@Eq.ndrec _v1_F (rightPivotCorrection _v1_F _v2_field _v3_dimension
    _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)
    _v7_pivot) (fun (_v46_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v7_pivot) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) _v7_pivot)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v7_pivot) _v46_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) (fun
    (_v47_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))) _v47_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) (fun (_v48_replacement : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v48_replacement)))) rfl (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension
    _v10_column)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) (fun
    (_v49_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) _v49_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) (fun (_v50_nextValue : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) _v50_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv
    _v1_F _v2_field (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit))
    (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) (fun (_v51_nextValue
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) _v51_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv
    _v1_F _v2_field (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit))
    (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) (fun (_v52_other :
    _v1_F) => (@Eq _v1_F _v52_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit)) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit)) (fun (_v53_replacement : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit)) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v53_replacement (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension
    _v10_column))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (fun (_v54_replacement : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v54_replacement (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension
    _v10_column))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv_mul _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit))) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_neg _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v7_pivot)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v4_width (fun (_v55_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v55_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v55_middle))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v4_width (fun (_v56_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v56_middle)) (rightPivotCorrection _v1_F
    _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_dimension _v10_column) (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot
    _v56_middle)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v57_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v57_middle) (_v6_right _v57_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) ((fun (_v58_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v58_middle) (_v6_right
    _v58_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))) _v57_middle))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v59_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v59_middle)
    (rightPivotCorrection _v1_F _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column) _v59_middle))) (fun (_v60_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v60_middle) (_v6_right _v60_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) ((fun (_v61_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v61_middle) (_v6_right
    _v61_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))) _v60_middle))) (fun (_v62_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right
    _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) (fun (_v63_nextValue : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rightPivotCorrection _v1_F _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column) _v62_middle)) _v63_nextValue)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) (fun (_v64_nextValue : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rightPivotCorrection _v1_F _v2_field _v3_dimension _v4_width _v6_right _v7_pivot _v8_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column) _v62_middle)) _v64_nextValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (_v6_right _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))) (fun (_v65_replacement : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right
    _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))) _v65_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right
    _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))) (fun (_v66_replacement : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v66_replacement)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right
    _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right _v62_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) (fun (_v67_other : _v1_F) => (@Eq _v1_F
    _v67_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle) (_v6_right
    _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v62_middle)
    (_v6_right _v62_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v68_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v68_middle) (_v6_right
    _v68_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v69_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v69_middle) (_v6_right
    _v69_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v70_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v70_middle) (_v6_right
    _v70_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) (fun (_v71_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v71_middle) (_v6_right
    _v71_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v72_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v72_middle) (_v6_right
    _v72_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v73_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v73_middle) (_v6_right
    _v73_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) (fun (_v74_replacement : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v75_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v75_middle) (_v6_right
    _v75_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v76_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v76_middle) (_v6_right
    _v76_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v77_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v77_middle) (_v6_right
    _v77_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))) _v74_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field))) (fun (_v78_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v79_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v79_middle) (_v6_right
    _v79_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) _v78_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))) (fun (_v80_nextValue : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v81_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v81_middle) (_v6_right
    _v81_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) _v80_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v82_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v82_middle) (_v6_right
    _v82_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))) (fun (_v83_nextValue : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v84_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v84_middle) (_v6_right
    _v84_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) _v83_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v85_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v85_middle) (_v6_right _v85_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) (fun (_v86_nextValue : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v87_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v87_middle) (_v6_right
    _v87_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) _v86_nextValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v88_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v88_middle) (_v6_right _v88_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v89_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v89_middle) (_v6_right
    _v89_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v90_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v90_middle) (_v6_right _v90_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))) (fun (_v91_replacement : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v92_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v92_middle) (_v6_right _v92_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v91_replacement))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v93_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v93_middle) (_v6_right
    _v93_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v94_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v94_middle) (_v6_right
    _v94_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) (fun (_v95_other : _v1_F) => (@Eq _v1_F
    _v95_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v96_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v96_middle) (_v6_right
    _v96_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v97_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v97_middle) (_v6_right _v97_middle
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v98_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v98_middle) (_v6_right
    _v98_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v99_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v99_middle) (_v6_right
    _v99_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))))) (fun (_v100_replacement : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v101_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v101_middle) (_v6_right
    _v101_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v100_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) _v11_leadingEntryZero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))) (fun (_v102_replacement : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v102_replacement))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.inv _v1_F _v2_field (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension)) _v8_pivotUnit) (_v6_right _v7_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v103_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v103_middle) (_v6_right
    _v103_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) (fun (_v104_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v9_row) _v104_middle) (_v6_right
    _v104_middle (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_column)))))))

theorem pivotEliminatedIdentity (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_dimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension))) (_v6_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_width))) (_v7_pivot : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width))) (_v8_pivotUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_right _v7_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))))
    (_v9_identityEvidence : (MatrixProductIdentity _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v5_left _v6_right)) : (MatrixProductIdentity _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_dimension _v4_width (fun (_v10_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (fun (_v11_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v10_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v11_middle)))) (fun (_v12_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v13_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (rightPivotCorrection _v1_F _v2_field _v3_dimension
    _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v13_column)
    (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v12_middle))))) :=
  (And.intro (fun (_v14_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (@Eq.ndrec _v1_F
    (matrixProductEntry _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_width) _v5_left _v6_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v14_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v14_row)) (fun (_v15_nextValue : _v1_F) => (@Eq _v1_F
    (matrixProductEntry _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_dimension _v4_width
    (fun (_v16_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (fun (_v17_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v16_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v17_middle)))) (fun (_v18_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v19_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (rightPivotCorrection _v1_F _v2_field _v3_dimension
    _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v19_column)
    (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v18_middle)))) _v14_row _v14_row)
    _v15_nextValue)) (pivotEliminatedEntry _v1_F _v2_field _v3_dimension _v4_width _v5_left _v6_right _v7_pivot _v8_pivotUnit
    _v14_row _v14_row ((And.right _v9_identityEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension
    _v14_row) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension) (fun (_v20_zeroLeft :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v14_row) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v3_dimension _v14_row (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v14_row) (fun (_v21_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension))) =>
    (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension))
    _v21_other (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v14_row))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension) _v20_zeroLeft)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) ((And.left _v9_identityEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension
    _v14_row)))) (fun (_v22_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (fun (_v23_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (fun (_v24_different : (((_v22_row = _v23_column) →
    False) : Prop)) => (@Eq.ndrec _v1_F (matrixProductEntry _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v5_left _v6_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v22_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v23_column)) (fun (_v25_nextValue : _v1_F) => (@Eq
    _v1_F (matrixProductEntry _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_dimension
    _v4_width (fun (_v26_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (fun (_v27_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (_v5_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v26_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v27_middle)))) (fun (_v28_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v29_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dimension)) => (rightPivotCorrection _v1_F _v2_field _v3_dimension
    _v4_width _v6_right _v7_pivot _v8_pivotUnit (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v29_column)
    (finOmit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_width) _v7_pivot _v28_middle)))) _v22_row _v23_column)
    _v25_nextValue)) (pivotEliminatedEntry _v1_F _v2_field _v3_dimension _v4_width _v5_left _v6_right _v7_pivot _v8_pivotUnit
    _v22_row _v23_column ((And.right _v9_identityEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension
    _v22_row) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension) (fun (_v30_zeroLeft :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v22_row) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v3_dimension _v22_row (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v22_row) (fun (_v31_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension))) =>
    (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimension))
    _v31_other (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v22_row))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimension) _v30_zeroLeft)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) ((And.right _v9_identityEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v22_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v23_column) (fun (_v32_liftedEq :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v22_row) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_dimension _v23_column))) => (_v24_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSucc_injective _v3_dimension _v22_row _v23_column _v32_liftedEq)))))))))

theorem stableNaturalLE (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rightArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (((((((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_left
    _v2_rightArgument) → False) : Prop) → False) : Prop) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_left
    _v2_rightArgument)) : Prop) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_comparison :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((∀ (_v4_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    (((((((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_comparison _v4_right) → False) : Prop) → False) : Prop) →
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_comparison _v4_right)) : Prop)) : Prop)) (fun (_v5_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v6_contradiction :
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_right) →
    False) : Prop) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v5_right))) (fun (_v7_leftSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_induction : ((∀ (_v8_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((((((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_leftSize
    _v8_right) → False) : Prop) → False) : Prop) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_leftSize _v8_right)) :
    Prop)) : Prop)) => (fun (_v10_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (show
    (((((((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_leftSize)
    _v10_right) → False) : Prop) → False) : Prop) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_leftSize) _v10_right)) : Prop) from (match _v10_right with
| (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) => (fun (_v11_contradiction :
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_leftSize)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop) → False) : Prop)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_leftSize)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v11_contradiction (fun (_v12_reduced :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_leftSize)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.successor_notBelow
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_leftSize) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_leftSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v7_leftSize)) _v12_reduced))))))
| (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_rightSize) => (fun (_v14_contradiction :
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_leftSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_rightSize)) → False) : Prop) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v7_leftSize _v13_rightSize (_v9_induction _v13_rightSize (fun
    (_v15_negation : (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_leftSize _v13_rightSize) → False) : Prop)) =>
    (_v14_contradiction (fun (_v16_reduced : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_leftSize) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_rightSize))) => (_v15_negation (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v7_leftSize _v13_rightSize
    _v16_reduced))))))))))))) _v1_left) _v2_rightArgument)

theorem identityFactorizationDimension (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_dimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_width) _v3_dimension)) (_v6_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_dimension)
    _v4_width)) (_v7_unitProduct : (MatrixProductIdentity _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v3_dimension _v4_width _v5_left _v6_right)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_dimension
    _v4_width) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((∀ (_v9_candidateWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v10_leftFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v9_candidateWidth) _v8_size)), ((∀ (_v11_rightFactor : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_size) _v9_candidateWidth)), ((∀ (_v12_identityEvidence :
    (MatrixProductIdentity _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v8_size
    _v9_candidateWidth _v10_leftFactor _v11_rightFactor)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_size
    _v9_candidateWidth)) : Prop)) : Prop)) : Prop)) : Prop)) (fun (_v13_candidateWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_leftFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v13_candidateWidth) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v15_rightFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_candidateWidth)) => (fun (_v16_identityEvidence :
    (MatrixProductIdentity _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_candidateWidth _v14_leftFactor _v15_rightFactor)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v13_candidateWidth))))) (fun (_v17_previousSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v22_induction : ((∀ (_v18_candidateWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v19_leftFactor : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v18_candidateWidth) _v17_previousSize)), ((∀ (_v20_rightFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v17_previousSize) _v18_candidateWidth)), ((∀ (_v21_identityEvidence : (MatrixProductIdentity _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v17_previousSize _v18_candidateWidth
    _v19_leftFactor _v20_rightFactor)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v17_previousSize
    _v18_candidateWidth)) : Prop)) : Prop)) : Prop)) : Prop)) => (fun (_v23_candidateWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v24_widthIndex : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((∀ (_v25_leftFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v24_widthIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize))), ((∀ (_v26_rightFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize)) _v24_widthIndex)), ((∀ (_v27_identityEvidence :
    (MatrixProductIdentity _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize) _v24_widthIndex _v25_leftFactor _v26_rightFactor)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize)
    _v24_widthIndex)) : Prop)) : Prop)) : Prop)) (fun (_v28_leftFactor : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize))) => (fun (_v29_rightFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v30_identityEvidence : (MatrixProductIdentity _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v28_leftFactor _v29_rightFactor)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.field_nontrivial
    _v1_F _v2_field) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v31_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v28_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v31_term) (_v29_rightFactor _v31_term
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize))))) (fun (_v32_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) _v32_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v33_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v28_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v33_term) (_v29_rightFactor _v33_term
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize))))) (fun (_v34_other : _v1_F) => (@Eq _v1_F
    _v34_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v35_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v28_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v35_term) (_v29_rightFactor _v35_term
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) ((And.left _v30_identityEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (fun (_v36_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v28_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v36_term)
    (_v29_rightFactor _v36_term (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize))))))))))) (fun
    (_v37_previousWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v41_unused : ((∀ (_v38_leftFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v37_previousWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize))), ((∀ (_v39_rightFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize)) _v37_previousWidth)), ((∀ (_v40_identityEvidence :
    (MatrixProductIdentity _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize) _v37_previousWidth _v38_leftFactor
    _v39_rightFactor)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousSize) _v37_previousWidth)) : Prop)) : Prop)) : Prop)) => (fun (_v42_leftFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize))) => (fun (_v43_rightFactor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth))) => (fun (_v44_identityEvidence :
    (MatrixProductIdentity _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth) _v42_leftFactor _v43_rightFactor)) =>
    ((stableNaturalLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth)) (fun (_v45_rankFailure :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousSize) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth)) → False) : Prop)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.field_nontrivial _v1_F _v2_field) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth) (fun (_v46_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field)))) (fun (_v47_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)) _v47_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth) (fun (_v48_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v42_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v48_term)
    (_v43_rightFactor _v48_term (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize))))) (fun
    (_v49_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)) _v49_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth) (fun (_v50_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v42_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v50_term)
    (_v43_rightFactor _v50_term (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize))))) (fun (_v51_other :
    _v1_F) => (@Eq _v1_F _v51_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth) (fun (_v52_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v42_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v52_term)
    (_v43_rightFactor _v52_term (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) ((And.left _v44_identityEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth) (fun (_v53_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth) (fun (_v54_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v42_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v54_term)
    (_v43_rightFactor _v54_term (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize)))) (fun (_v55_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field))) (fun (_v56_pivot : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v42_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v56_pivot)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field))) (fun (_v57_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v42_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v56_pivot) (_v43_rightFactor _v56_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize))) _v57_nextValue)) (@Eq.ndrec _v1_F
    (_v43_rightFactor _v56_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize)) (fun
    (_v58_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v42_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v56_pivot) (_v43_rightFactor _v56_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v42_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v56_pivot)
    _v58_replacement))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.field_tight _v1_F _v2_field (_v43_rightFactor _v56_pivot
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize)) (fun (_v59_pivotUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v43_rightFactor _v56_pivot (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize)))) =>
    (_v45_rankFailure (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v17_previousSize _v37_previousWidth
    (_v22_induction _v37_previousWidth (fun (_v60_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousSize)) =>
    (fun (_v61_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousWidth)) => (_v42_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousSize _v60_row) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth) _v56_pivot _v61_middle)))) (fun (_v62_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousWidth)) => (fun (_v63_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousSize)) => (rightPivotCorrection _v1_F _v2_field
    _v17_previousSize _v37_previousWidth _v43_rightFactor _v56_pivot _v59_pivotUnit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousSize _v63_column) (finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth) _v56_pivot _v62_middle)))) (pivotEliminatedIdentity
    _v1_F _v2_field _v17_previousSize _v37_previousWidth _v42_leftFactor _v43_rightFactor _v56_pivot _v59_pivotUnit
    _v44_identityEvidence))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (_v42_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousSize) _v56_pivot))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_const_zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousWidth))))))))))) _v23_candidateWidth)))) _v3_dimension)
    _v4_width _v5_left _v6_right _v7_unitProduct)

end rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension

end
