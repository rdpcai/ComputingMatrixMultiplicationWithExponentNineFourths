import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums

def sumThree (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_depth
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth)
    _v4_columns) _v3_rows)) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v6_values _v7_index _v8_index _v9_index)))))))

theorem sumThree_commute_sum (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_terms : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_terms)
    _v5_depth) _v4_columns) _v3_rows)) : ((sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v8_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v9_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v10_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_terms (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (_v7_values _v8_row
    _v9_column _v10_depth _v11_index))))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_terms (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (sumThree _v1_F _v2_ring _v3_rows _v4_columns
    _v5_depth (fun (_v13_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v14_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v15_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v13_row _v14_column _v15_depth
    _v12_index)))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_terms (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v16_index
    _v18_index _v19_index _v17_index))))))))) (fun (_v20_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_terms (fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (_v7_values _v21_index
    _v22_index _v23_index _v24_index))))))))) _v20_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v3_rows (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_terms (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (_v7_values _v25_index _v26_index _v27_index
    _v28_index)))))))) (fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_terms (fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v29_index _v31_index _v32_index
    _v30_index)))))))) (fun (_v33_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_terms (fun (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v36_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v33_index _v34_index _v36_index
    _v35_index))))))) (fun (_v37_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_terms (fun (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (_v7_values _v33_index
    _v38_index _v39_index _v40_index))))))) _v37_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v4_columns (fun (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_terms (fun (_v43_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (_v7_values _v33_index
    _v41_index _v42_index _v43_index)))))) (fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_terms (fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v46_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v33_index
    _v44_index _v46_index _v45_index)))))) (fun (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring _v5_depth _v6_terms (fun (_v48_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (fun (_v49_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (_v7_values _v33_index _v47_index _v48_row _v49_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_terms (fun (_v50_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v51_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v33_index _v51_index _v52_index
    _v50_index))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring _v4_columns _v6_terms (fun
    (_v53_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v54_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v55_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v33_index
    _v53_row _v55_index _v54_column))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_terms (fun
    (_v56_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v57_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v58_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v59_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v57_index _v58_index _v59_index
    _v56_index))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring _v3_rows _v6_terms (fun (_v60_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v61_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_terms)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v62_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v63_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v60_row _v62_index _v63_index
    _v61_column)))))))))

theorem sumThree_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_depth
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth)
    _v4_columns) _v3_rows)) (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth)
    _v4_columns) _v3_rows)) (_v11_pointwise : (∀ (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)), (∀
    (_v9_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)), (∀ (_v10_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)), ((_v6_left _v8_row _v9_column _v10_depth) = (_v7_right _v8_row
    _v9_column _v10_depth)))))) : ((sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth _v6_left) = (sumThree _v1_F _v2_ring
    _v3_rows _v4_columns _v5_depth _v7_right)) :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v3_rows (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v6_left _v12_index _v13_index _v14_index)))))) (fun
    (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_right _v15_index
    _v16_index _v17_index)))))) (fun (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_columns (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v6_left _v18_index
    _v19_index _v20_index)))) (fun (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_right _v18_index _v21_index _v22_index)))) (fun
    (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v5_depth (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v6_left _v18_index _v23_index _v24_index)) (fun (_v25_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_right _v18_index _v23_index _v25_index)) (fun
    (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v11_pointwise _v18_index _v23_index
    _v26_index)))))))

theorem sumThree_rankOne (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_depth
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_rows)) (_v7_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_columns)) (_v8_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth)) : ((sumThree _v1_F _v2_ring _v3_rows _v4_columns
    _v5_depth (fun (_v9_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v10_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v11_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v9_row) (_v7_second _v10_column))
    (_v8_third _v11_depth)))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rows _v6_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v12_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))))
    (fun (_v13_endpoint : _v1_F) => ((sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v14_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v15_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v16_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v14_row) (_v7_second _v15_column))
    (_v8_third _v16_depth)))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v13_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v17_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third)))) (fun (_v18_endpoint : _v1_F) =>
    (@Eq _v1_F (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v19_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v20_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v21_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v19_row) (_v7_second _v20_column))
    (_v8_third _v21_depth)))))) _v18_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v3_rows
    (fun (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v22_index) (_v7_second _v23_index)) (_v8_third _v24_index))))))) (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v25_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third))) (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v27_index)))) (fun (_v28_endpoint : _v1_F) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v29_index)) (_v8_third _v30_index)))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v28_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v26_index) (_v7_second _v31_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third)))) (fun (_v32_endpoint : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v33_index)) (_v8_third _v34_index)))))) _v32_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_columns (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v35_index)) (_v8_third _v36_index))))) (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v26_index) (_v7_second _v37_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third))) (fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v38_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v5_depth _v8_third)) (fun (_v39_endpoint : _v1_F) => (@Eq _v1_F _v39_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v38_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v5_depth _v8_third)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v26_index) (_v7_second _v38_index))
    (_v8_third _v40_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring _v5_depth
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v26_index) (_v7_second _v38_index))
    _v8_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v41_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v5_depth _v8_third)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v42_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v5_depth _v8_third)) (fun (_v43_endpoint : _v1_F) => (@Eq _v1_F _v43_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v26_index) (_v7_second _v44_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v26_index) (_v7_second _v45_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_F _v2_ring _v4_columns (fun (_v46_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v46_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v5_depth _v8_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v26_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v26_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second)) (fun (_v47_endpoint : _v1_F) =>
    (@Eq _v1_F _v47_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v26_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v26_index) (_v7_second _v48_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F
    _v2_ring _v4_columns (_v6_first _v26_index) _v7_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v49_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rows (fun (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v50_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third)) (fun (_v51_endpoint : _v1_F) => (@Eq
    _v1_F _v51_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v52_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v53_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v53_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_F _v2_ring _v3_rows (fun (_v54_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v54_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth _v8_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rows _v6_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows _v6_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second)) (fun (_v55_endpoint : _v1_F) =>
    (@Eq _v1_F _v55_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows _v6_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v56_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_first _v56_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_F _v2_ring _v3_rows _v6_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns _v7_second))))

theorem sum_scaled_identity_row (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_scale : _v1_F) (_v4_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) (_v6_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v4_size)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_size (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_scale
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v7_index)) (_v6_values
    _v7_index)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_scale (_v6_values _v5_row))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_size (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v8_index)
    (_v6_values _v8_index)))) (fun (_v9_endpoint : _v1_F) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v4_size (fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v3_scale ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row
    _v10_index)) (_v6_values _v10_index)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_scale
    _v9_endpoint))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_size (fun (_v11_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v3_scale (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v11_index) (_v6_values
    _v11_index))))) (fun (_v12_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v4_size (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v3_scale ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row
    _v13_index)) (_v6_values _v13_index)))) _v12_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v4_size (fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v3_scale ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row
    _v14_index)) (_v6_values _v14_index))) (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v15_index) (_v6_values
    _v15_index)))) (fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v3_scale
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v16_index) (_v6_values
    _v16_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_size (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v17_index)
    (_v6_values _v17_index))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_size (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v18_index)
    (_v6_values _v18_index))))) (fun (_v19_endpoint : _v1_F) => (@Eq _v1_F _v19_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_size (fun (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v20_index)
    (_v6_values _v20_index))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_size (fun
    (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v21_index) (_v6_values
    _v21_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring _v4_size _v3_scale (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_size) _v5_row _v22_index)
    (_v6_values _v22_index)))))) (_v6_values _v5_row) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity_apply _v1_F
    _v2_ring _v4_size _v6_values _v5_row))

theorem sumThree_identity (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_depth
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows))
    (_v7_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) (_v8_level :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) (_v9_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth) _v4_columns) _v3_rows)) : ((sumThree _v1_F _v2_ring
    _v3_rows _v4_columns _v5_depth (fun (_v10_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun
    (_v11_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v12_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v10_row)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) _v7_column _v11_column))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_depth) _v8_level _v12_depth)) (_v9_values
    _v10_row _v11_column _v12_depth)))))) = (_v9_values _v6_row _v7_column _v8_level)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v13_index)
    (_v9_values _v13_index _v7_column _v8_level)))) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F (sumThree _v1_F _v2_ring _v3_rows
    _v4_columns _v5_depth (fun (_v15_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v16_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v17_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v15_row)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) _v7_column _v16_column))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_depth) _v8_level _v17_depth)) (_v9_values
    _v15_row _v16_column _v17_depth)))))) _v14_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v3_rows (fun (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v18_index)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) _v7_column _v19_index))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_depth) _v8_level _v20_index)) (_v9_values
    _v18_index _v19_index _v20_index))))))) (fun (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v21_index) (_v9_values
    _v21_index _v7_column _v8_level))) (fun (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v22_index)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) _v7_column _v23_index))
    (_v9_values _v22_index _v23_index _v8_level)))) (fun (_v24_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v22_index)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) _v7_column _v25_index))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_depth) _v8_level _v26_index)) (_v9_values
    _v22_index _v25_index _v26_index)))))) _v24_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v4_columns (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v22_index)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) _v7_column _v27_index))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_depth) _v8_level _v28_index)) (_v9_values
    _v22_index _v27_index _v28_index))))) (fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v22_index)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) _v7_column _v29_index))
    (_v9_values _v22_index _v29_index _v8_level))) (fun (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_columns)) => (sum_scaled_identity_row _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v22_index)
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) _v7_column _v30_index)) _v5_depth
    _v8_level (_v9_values _v22_index _v30_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v22_index) (_v9_values
    _v22_index _v7_column _v8_level)) (sum_scaled_identity_row _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) _v6_row _v22_index) _v4_columns
    _v7_column (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (_v9_values _v22_index
    _v31_index _v8_level)))))) (_v9_values _v6_row _v7_column _v8_level)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity_apply _v1_F _v2_ring _v3_rows (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (_v9_values _v32_index _v7_column _v8_level)) _v6_row))

def weightedSumThree (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_depth
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_rows)) (_v7_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_columns)) (_v8_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth)) (_v9_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth) _v4_columns) _v3_rows)) : _v1_F :=
  (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v10_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows)) => (fun (_v11_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v12_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_first _v10_row) (_v7_second _v11_column)) (_v8_third
    _v12_depth)) (_v9_values _v10_row _v11_column _v12_depth))))))

theorem sumThree_commute (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_depth
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sourceRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_sourceColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sourceDepth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_sourceDepth) _v7_sourceColumns) _v6_sourceRows) _v5_depth)
    _v4_columns) _v3_rows)) : ((sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v10_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v11_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v12_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (sumThree _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns
    _v8_sourceDepth (fun (_v13_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v14_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v15_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (_v9_values _v10_row _v11_column _v12_depth _v13_row
    _v14_column _v15_depth))))))))) = (sumThree _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (fun (_v16_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v17_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v18_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth
    (fun (_v19_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v20_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v21_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v9_values _v19_row _v20_column _v21_depth _v16_row
    _v17_column _v18_depth)))))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_sourceRows (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth
    (fun (_v23_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v24_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v25_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v7_sourceColumns (fun (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_sourceDepth (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (_v9_values _v23_row _v24_column _v25_depth _v22_index
    _v26_index _v27_index))))))))))) (fun (_v28_endpoint : _v1_F) => (@Eq _v1_F (sumThree _v1_F _v2_ring _v3_rows _v4_columns
    _v5_depth (fun (_v29_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v30_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v31_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_sourceRows (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_sourceColumns (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v8_sourceDepth (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) =>
    (_v9_values _v29_row _v30_column _v31_depth _v32_index _v33_index _v34_index))))))))))) _v28_endpoint)) (sumThree_commute_sum
    _v1_F _v2_ring _v3_rows _v4_columns _v5_depth _v6_sourceRows (fun (_v35_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v36_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v37_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (fun (_v38_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v7_sourceColumns (fun (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_sourceDepth (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (_v9_values _v35_row _v36_column _v37_depth _v38_term
    _v39_index _v40_index)))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_sourceRows (fun
    (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_sourceColumns (fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v8_sourceDepth (fun (_v43_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) =>
    (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v44_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows)) => (fun (_v45_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v46_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v9_values _v44_row _v45_column _v46_depth _v41_index
    _v42_index _v43_index))))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v6_sourceRows (fun
    (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (sumThree _v1_F _v2_ring _v3_rows
    _v4_columns _v5_depth (fun (_v48_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v49_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v50_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v7_sourceColumns (fun (_v51_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_sourceDepth (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (_v9_values _v48_row _v49_column _v50_depth _v47_index
    _v51_index _v52_index)))))))))) (fun (_v53_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_sourceColumns (fun (_v54_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v8_sourceDepth (fun (_v55_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) =>
    (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v56_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows)) => (fun (_v57_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v58_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v9_values _v56_row _v57_column _v58_depth _v53_index
    _v54_index _v55_index)))))))))) (fun (_v59_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_sourceColumns (fun (_v60_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (sumThree _v1_F _v2_ring _v3_rows _v4_columns
    _v5_depth (fun (_v61_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v62_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v63_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v8_sourceDepth (fun (_v64_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (_v9_values
    _v61_row _v62_column _v63_depth _v59_index _v60_index _v64_index))))))))) (fun (_v65_endpoint : _v1_F) => (@Eq _v1_F (sumThree
    _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v66_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (fun (_v67_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v68_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v7_sourceColumns (fun (_v69_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_sourceDepth (fun (_v70_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (_v9_values _v66_row _v67_column _v68_depth _v59_index
    _v69_index _v70_index))))))))) _v65_endpoint)) (sumThree_commute_sum _v1_F _v2_ring _v3_rows _v4_columns _v5_depth
    _v7_sourceColumns (fun (_v71_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v72_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v73_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (fun (_v74_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v8_sourceDepth (fun (_v75_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) =>
    (_v9_values _v71_row _v72_column _v73_depth _v59_index _v74_term _v75_index))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_sourceColumns (fun (_v76_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v8_sourceDepth (fun (_v77_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) =>
    (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v78_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows)) => (fun (_v79_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v80_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v9_values _v78_row _v79_column _v80_depth _v59_index
    _v76_index _v77_index))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v7_sourceColumns
    (fun (_v81_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (sumThree _v1_F _v2_ring _v3_rows
    _v4_columns _v5_depth (fun (_v82_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v83_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v84_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v8_sourceDepth (fun (_v85_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (_v9_values
    _v82_row _v83_column _v84_depth _v59_index _v81_index _v85_index)))))))) (fun (_v86_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v8_sourceDepth (fun (_v87_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) =>
    (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v88_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows)) => (fun (_v89_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v90_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v9_values _v88_row _v89_column _v90_depth _v59_index
    _v86_index _v87_index)))))))) (fun (_v91_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) =>
    (sumThree_commute_sum _v1_F _v2_ring _v3_rows _v4_columns _v5_depth _v8_sourceDepth (fun (_v92_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v93_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v94_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (fun (_v95_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (_v9_values _v92_row _v93_column _v94_depth _v59_index
    _v91_index _v95_term))))))))))))

theorem sumThree_scale_left (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_scalar : _v1_F) (_v7_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth) _v4_columns) _v3_rows)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar (sumThree _v1_F _v2_ring _v3_rows _v4_columns
    _v5_depth _v7_values)) = (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v8_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v9_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v10_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (_v7_values _v8_row _v9_column _v10_depth))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar ((fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v12_index
    _v13_index _v14_index)))))) _v11_index)))) (fun (_v15_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v16_index _v17_index _v18_index))))))))
    _v15_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring _v3_rows _v6_scalar (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v19_index _v20_index _v21_index)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (_v7_values _v22_index _v23_index _v24_index))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v3_rows (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar ((fun (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v26_index
    _v27_index _v28_index)))))) _v25_index))) (fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar (_v7_values _v29_index _v30_index
    _v31_index))))))) (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar ((fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v32_index _v34_index _v35_index))))
    _v33_index)))) (fun (_v36_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_scalar (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v32_index
    _v37_index _v38_index)))))) _v36_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring
    _v4_columns _v6_scalar (fun (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v32_index _v39_index _v40_index)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_depth (fun (_v42_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar (_v7_values _v32_index _v41_index
    _v42_index)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_columns (fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar ((fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (_v7_values _v32_index _v44_index _v45_index))))
    _v43_index))) (fun (_v46_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v47_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (_v7_values _v32_index _v46_index _v47_index))))) (fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum
    _v1_F _v2_ring _v5_depth _v6_scalar (fun (_v49_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (_v7_values _v32_index _v48_index _v49_index)))))))))

theorem sumThree_scale_right (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_scalar : _v1_F) (_v7_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth) _v4_columns) _v3_rows)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth
    _v7_values) _v6_scalar) = (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v8_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v9_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v10_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v7_values _v8_row _v9_column _v10_depth) _v6_scalar)))))) :=
  (@Eq.ndrec _v1_F (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v11_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v12_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v13_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (_v7_values _v11_row _v12_column _v13_depth)))))) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth
    _v7_values) _v6_scalar) _v14_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_scalar (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth _v7_values)) (fun (_v15_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth
    _v7_values) _v6_scalar) _v15_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (sumThree
    _v1_F _v2_ring _v3_rows _v4_columns _v5_depth _v7_values) _v6_scalar) (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth
    (fun (_v16_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v17_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v18_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (_v7_values _v16_row _v17_column _v18_depth)))))) (sumThree_scale_left _v1_F _v2_ring _v3_rows _v4_columns
    _v5_depth _v6_scalar _v7_values)) (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v19_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v20_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v21_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v7_values _v19_row _v20_column _v21_depth) _v6_scalar))))) (sumThree_congr _v1_F _v2_ring _v3_rows _v4_columns
    _v5_depth (fun (_v22_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v23_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v24_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (_v7_values _v22_row _v23_column _v24_depth))))) (fun (_v25_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v26_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v27_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v7_values _v25_row _v26_column _v27_depth) _v6_scalar)))) (fun (_v28_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v29_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v30_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm
    _v1_F _v2_ring _v6_scalar (_v7_values _v28_row _v29_column _v30_depth)))))))

theorem weightedSumThree_compose (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sourceRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_sourceColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_sourceDepth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_rows)) (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_columns)) (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_depth)) (_v12_firstMatrix :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_sourceRows)
    _v3_rows)) (_v13_secondMatrix : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_sourceColumns) _v4_columns)) (_v14_thirdMatrix :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_sourceDepth)
    _v5_depth)) (_v15_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v8_sourceDepth)
    _v7_sourceColumns) _v6_sourceRows)) : ((weightedSumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth _v9_first _v10_second
    _v11_third (fun (_v16_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v17_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v18_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (weightedSumThree _v1_F _v2_ring _v6_sourceRows
    _v7_sourceColumns _v8_sourceDepth (_v12_firstMatrix _v16_row) (_v13_secondMatrix _v17_column) (_v14_thirdMatrix _v18_depth)
    _v15_values))))) = (weightedSumThree _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (fun (_v19_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v3_rows (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v20_index) (_v12_firstMatrix _v20_index
    _v19_sourceIndex))))) (fun (_v21_sourceIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v22_index) (_v13_secondMatrix _v22_index _v21_sourceIndex))))) (fun (_v23_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v5_depth (fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v24_index) (_v14_thirdMatrix _v24_index
    _v23_sourceIndex))))) _v15_values)) :=
  (@Eq.ndrec _v1_F (sumThree _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (fun (_v25_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v26_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v27_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth
    (fun (_v28_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v29_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v30_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v28_row) (_v12_firstMatrix _v28_row _v25_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v29_column) (_v13_secondMatrix _v29_column _v26_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v30_depth) (_v14_thirdMatrix _v30_depth
    _v27_depth))) (_v15_values _v25_row _v26_column _v27_depth)))))))))) (fun (_v31_endpoint : _v1_F) => (@Eq _v1_F
    (weightedSumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth _v9_first _v10_second _v11_third (fun (_v32_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v33_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v34_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (weightedSumThree _v1_F _v2_ring _v6_sourceRows
    _v7_sourceColumns _v8_sourceDepth (_v12_firstMatrix _v32_row) (_v13_secondMatrix _v33_column) (_v14_thirdMatrix _v34_depth)
    _v15_values))))) _v31_endpoint)) (@Eq.ndrec _v1_F (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v35_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v36_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v37_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (sumThree _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns
    _v8_sourceDepth (fun (_v38_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v39_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v40_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v35_row) (_v12_firstMatrix _v35_row _v38_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v36_column) (_v13_secondMatrix _v36_column _v39_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v37_depth) (_v14_thirdMatrix _v37_depth
    _v40_depth))) (_v15_values _v38_row _v39_column _v40_depth)))))))))) (fun (_v41_endpoint : _v1_F) => (@Eq _v1_F
    (weightedSumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth _v9_first _v10_second _v11_third (fun (_v42_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v43_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v44_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (weightedSumThree _v1_F _v2_ring _v6_sourceRows
    _v7_sourceColumns _v8_sourceDepth (_v12_firstMatrix _v42_row) (_v13_secondMatrix _v43_column) (_v14_thirdMatrix _v44_depth)
    _v15_values))))) _v41_endpoint)) (sumThree_congr _v1_F _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v45_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v46_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v47_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v45_row) (_v10_second _v46_column))
    (_v11_third _v47_depth)) (weightedSumThree _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (_v12_firstMatrix
    _v45_row) (_v13_secondMatrix _v46_column) (_v14_thirdMatrix _v47_depth) _v15_values))))) (fun (_v48_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v49_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v50_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (sumThree _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns
    _v8_sourceDepth (fun (_v51_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v52_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v53_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v48_row) (_v12_firstMatrix _v48_row _v51_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v49_column) (_v13_secondMatrix _v49_column _v52_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v50_depth) (_v14_thirdMatrix _v50_depth
    _v53_depth))) (_v15_values _v51_row _v52_column _v53_depth))))))))) (fun (_v54_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v55_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v56_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (@Eq.ndrec _v1_F (sumThree _v1_F _v2_ring _v6_sourceRows
    _v7_sourceColumns _v8_sourceDepth (fun (_v57_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun
    (_v58_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v59_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second _v55_column))
    (_v11_third _v56_depth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v12_firstMatrix _v54_row _v57_row) (_v13_secondMatrix _v55_column _v58_column)) (_v14_thirdMatrix _v56_depth
    _v59_depth)) (_v15_values _v57_row _v58_column _v59_depth))))))) (fun (_v60_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second _v55_column))
    (_v11_third _v56_depth)) (weightedSumThree _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (_v12_firstMatrix
    _v54_row) (_v13_secondMatrix _v55_column) (_v14_thirdMatrix _v56_depth) _v15_values)) _v60_endpoint)) (sumThree_scale_left
    _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second _v55_column))
    (_v11_third _v56_depth)) (fun (_v61_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun
    (_v62_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v63_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v12_firstMatrix _v54_row _v61_row) (_v13_secondMatrix
    _v55_column _v62_column)) (_v14_thirdMatrix _v56_depth _v63_depth)) (_v15_values _v61_row _v62_column _v63_depth))))))
    (sumThree _v1_F _v2_ring _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (fun (_v64_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v65_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v66_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v54_row) (_v12_firstMatrix _v54_row _v64_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v55_column) (_v13_secondMatrix _v55_column _v65_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v56_depth) (_v14_thirdMatrix _v56_depth
    _v66_depth))) (_v15_values _v64_row _v65_column _v66_depth)))))) (sumThree_congr _v1_F _v2_ring _v6_sourceRows
    _v7_sourceColumns _v8_sourceDepth (fun (_v67_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun
    (_v68_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v69_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second _v55_column))
    (_v11_third _v56_depth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v12_firstMatrix _v54_row _v67_row) (_v13_secondMatrix _v55_column _v68_column)) (_v14_thirdMatrix _v56_depth
    _v69_depth)) (_v15_values _v67_row _v68_column _v69_depth)))))) (fun (_v70_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v71_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v72_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v54_row) (_v12_firstMatrix _v54_row _v70_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v55_column) (_v13_secondMatrix _v55_column _v71_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v56_depth) (_v14_thirdMatrix _v56_depth
    _v72_depth))) (_v15_values _v70_row _v71_column _v72_depth))))) (fun (_v73_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v74_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v75_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second _v55_column))
    (_v11_third _v56_depth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v12_firstMatrix _v54_row _v73_row) (_v13_secondMatrix
    _v55_column _v74_column)) (_v14_thirdMatrix _v56_depth _v75_depth))) (fun (_v76_endpoint : _v1_F) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second
    _v55_column)) (_v11_third _v56_depth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v12_firstMatrix _v54_row _v73_row) (_v13_secondMatrix _v55_column _v74_column)) (_v14_thirdMatrix _v56_depth
    _v75_depth)) (_v15_values _v73_row _v74_column _v75_depth))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v76_endpoint (_v15_values _v73_row _v74_column _v75_depth)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second _v55_column))
    (_v11_third _v56_depth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v12_firstMatrix _v54_row _v73_row) (_v13_secondMatrix
    _v55_column _v74_column)) (_v14_thirdMatrix _v56_depth _v75_depth))) (_v15_values _v73_row _v74_column _v75_depth)) (fun
    (_v77_endpoint : _v1_F) => (@Eq _v1_F _v77_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second _v55_column))
    (_v11_third _v56_depth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v12_firstMatrix _v54_row _v73_row) (_v13_secondMatrix
    _v55_column _v74_column)) (_v14_thirdMatrix _v56_depth _v75_depth))) (_v15_values _v73_row _v74_column _v75_depth)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second _v55_column))
    (_v11_third _v56_depth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v12_firstMatrix _v54_row _v73_row) (_v13_secondMatrix _v55_column _v74_column)) (_v14_thirdMatrix _v56_depth
    _v75_depth)) (_v15_values _v73_row _v74_column _v75_depth))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v10_second _v55_column))
    (_v11_third _v56_depth)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v12_firstMatrix _v54_row _v73_row) (_v13_secondMatrix
    _v55_column _v74_column)) (_v14_thirdMatrix _v56_depth _v75_depth)) (_v15_values _v73_row _v74_column _v75_depth)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v54_row) (_v12_firstMatrix _v54_row
    _v73_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v10_second _v55_column) (_v13_secondMatrix
    _v55_column _v74_column))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v56_depth)
    (_v14_thirdMatrix _v56_depth _v75_depth))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.mul_three_pairs _v1_F
    _v2_ring (_v9_first _v54_row) (_v10_second _v55_column) (_v11_third _v56_depth) (_v12_firstMatrix _v54_row _v73_row)
    (_v13_secondMatrix _v55_column _v74_column) (_v14_thirdMatrix _v56_depth _v75_depth)))))))))))) (sumThree _v1_F _v2_ring
    _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (fun (_v78_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_sourceRows)) => (fun (_v79_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun
    (_v80_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (sumThree _v1_F _v2_ring _v3_rows
    _v4_columns _v5_depth (fun (_v81_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v82_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v83_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v81_row) (_v12_firstMatrix _v81_row _v78_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v82_column) (_v13_secondMatrix _v82_column _v79_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v83_depth) (_v14_thirdMatrix _v83_depth
    _v80_depth))) (_v15_values _v78_row _v79_column _v80_depth)))))))))) (sumThree_commute _v1_F _v2_ring _v3_rows _v4_columns
    _v5_depth _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (fun (_v84_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows)) => (fun (_v85_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v86_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (fun (_v87_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v88_fourth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v89_fifth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v84_row) (_v12_firstMatrix _v84_row _v87_term)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v10_second _v85_column) (_v13_secondMatrix _v85_column _v88_fourth)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v86_depth) (_v14_thirdMatrix _v86_depth
    _v89_fifth))) (_v15_values _v87_term _v88_fourth _v89_fifth)))))))))) (weightedSumThree _v1_F _v2_ring _v6_sourceRows
    _v7_sourceColumns _v8_sourceDepth (fun (_v90_sourceIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v91_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v91_index) (_v12_firstMatrix _v91_index _v90_sourceIndex))))) (fun (_v92_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_columns (fun (_v93_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v10_second _v93_index) (_v13_secondMatrix _v93_index
    _v92_sourceIndex))))) (fun (_v94_sourceIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v95_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v11_third _v95_index) (_v14_thirdMatrix _v95_index _v94_sourceIndex))))) _v15_values) (sumThree_congr _v1_F
    _v2_ring _v6_sourceRows _v7_sourceColumns _v8_sourceDepth (fun (_v96_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_sourceRows)) => (fun (_v97_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun
    (_v98_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (sumThree _v1_F _v2_ring _v3_rows
    _v4_columns _v5_depth (fun (_v99_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v100_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v101_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v99_row) (_v12_firstMatrix _v99_row _v96_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v100_column) (_v13_secondMatrix _v100_column _v97_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v101_depth) (_v14_thirdMatrix _v101_depth
    _v98_depth))) (_v15_values _v96_row _v97_column _v98_depth))))))))) (fun (_v102_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun (_v103_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v104_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v105_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v3_rows (fun (_v106_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v106_index) (_v12_firstMatrix _v106_index
    _v105_sourceIndex))))) _v102_row) ((fun (_v107_sourceIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_sourceColumns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v108_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v108_index) (_v13_secondMatrix _v108_index _v107_sourceIndex))))) _v103_column)) ((fun
    (_v109_sourceIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v110_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v11_third _v110_index) (_v14_thirdMatrix _v110_index _v109_sourceIndex))))) _v104_depth)) (_v15_values _v102_row
    _v103_column _v104_depth))))) (fun (_v111_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_sourceRows)) => (fun
    (_v112_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_sourceColumns)) => (fun (_v113_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_sourceDepth)) => (@Eq.ndrec _v1_F (sumThree _v1_F _v2_ring _v3_rows
    _v4_columns _v5_depth (fun (_v114_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v115_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v116_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v114_row) (_v12_firstMatrix _v114_row
    _v111_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v10_second _v115_column) (_v13_secondMatrix
    _v115_column _v112_column))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v116_depth)
    (_v14_thirdMatrix _v116_depth _v113_depth))))))) (fun (_v117_endpoint : _v1_F) => ((sumThree _v1_F _v2_ring _v3_rows
    _v4_columns _v5_depth (fun (_v118_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v119_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v120_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v118_row) (_v12_firstMatrix _v118_row _v111_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v10_second _v119_column) (_v13_secondMatrix _v119_column _v112_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v120_depth) (_v14_thirdMatrix _v120_depth
    _v113_depth))) (_v15_values _v111_row _v112_column _v113_depth)))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v117_endpoint (_v15_values _v111_row _v112_column _v113_depth)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (sumThree _v1_F _v2_ring _v3_rows _v4_columns _v5_depth
    (fun (_v121_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v122_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v123_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v121_row) (_v12_firstMatrix _v121_row
    _v111_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v10_second _v122_column) (_v13_secondMatrix
    _v122_column _v112_column))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v123_depth)
    (_v14_thirdMatrix _v123_depth _v113_depth))))))) (_v15_values _v111_row _v112_column _v113_depth)) (fun (_v124_endpoint :
    _v1_F) => (@Eq _v1_F _v124_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (sumThree _v1_F
    _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v125_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun
    (_v126_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v127_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v125_row) (_v12_firstMatrix _v125_row
    _v111_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v10_second _v126_column) (_v13_secondMatrix
    _v126_column _v112_column))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v127_depth)
    (_v14_thirdMatrix _v127_depth _v113_depth))))))) (_v15_values _v111_row _v112_column _v113_depth)))) rfl (sumThree _v1_F
    _v2_ring _v3_rows _v4_columns _v5_depth (fun (_v128_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun
    (_v129_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v130_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_first _v128_row) (_v12_firstMatrix _v128_row _v111_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v10_second _v129_column) (_v13_secondMatrix _v129_column _v112_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v130_depth) (_v14_thirdMatrix _v130_depth
    _v113_depth))) (_v15_values _v111_row _v112_column _v113_depth)))))) (sumThree_scale_right _v1_F _v2_ring _v3_rows _v4_columns
    _v5_depth (_v15_values _v111_row _v112_column _v113_depth) (fun (_v131_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows)) => (fun (_v132_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v133_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v131_row) (_v12_firstMatrix _v131_row
    _v111_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v10_second _v132_column) (_v13_secondMatrix
    _v132_column _v112_column))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v133_depth)
    (_v14_thirdMatrix _v133_depth _v113_depth)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rows (fun (_v134_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v134_index) (_v12_firstMatrix _v134_index
    _v111_row)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_columns (fun (_v135_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_second _v135_index) (_v13_secondMatrix _v135_index _v112_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_depth (fun (_v136_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v11_third _v136_index) (_v14_thirdMatrix _v136_index _v113_depth))))) (sumThree_rankOne _v1_F _v2_ring _v3_rows
    _v4_columns _v5_depth (fun (_v137_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v9_first _v137_index) (_v12_firstMatrix _v137_index
    _v111_row))) (fun (_v138_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v10_second _v138_index) (_v13_secondMatrix _v138_index
    _v112_column))) (fun (_v139_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_third _v139_index) (_v14_thirdMatrix _v139_index
    _v113_depth))))))))))

end rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums

end
