import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part4

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

theorem midpointTheTwoEarlierCopyInsertionsGiveTheExactWeightedProductExchange (_v1_rowCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_originalCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_rowCount)) (_v3_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_rowCount))
    (_v4_current : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) (_v5_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) (_v6_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) (_v7_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_rightCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v9_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v9_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v10_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v12_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v12_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v12_row))) _v11_row) ((fun (_v13_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v13_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_row))) _v10_row) ((fun (_v14_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v14_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_row))) _v9_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v15_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v15_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v15_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v16_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v16_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v17_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v17_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v17_row))) _v16_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v19_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v19_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v20_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v21_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v22_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v22_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v22_row))) _v21_row) ((fun (_v23_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v23_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v21_row))) _v20_row) ((fun (_v24_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v24_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v20_row))) _v19_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) _v18_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v25_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v25_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v26_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v26_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v26_row))) _v25_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) (fun (_v27_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v28_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v28_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v29_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v30_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v31_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v31_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v31_row))) _v30_row) ((fun (_v32_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v32_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v30_row))) _v29_row) ((fun (_v33_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v33_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v29_row))) _v28_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) _v27_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_rowCount (fun (_v34_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v34_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v35_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v36_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v37_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v37_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v37_row))) _v36_row) ((fun (_v38_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v38_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v36_row))) _v35_row) ((fun (_v39_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v39_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v35_row))) _v34_row))))) (fun (_v40_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v41_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v41_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v42_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v43_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v44_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v44_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v44_row))) _v43_row) ((fun (_v45_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v45_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v43_row))) _v42_row) ((fun (_v46_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v46_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v42_row))) _v41_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v47_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v47_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v48_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v48_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v48_row))) _v47_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v49_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v49_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v50_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v50_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v50_row))) _v49_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (scheduleProduct _v1_rowCount (fun (_v51_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v51_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v52_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v52_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v51_row)))))) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    _v1_rowCount (fun (_v54_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v54_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v55_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v56_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v57_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v57_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v57_row))) _v56_row) ((fun (_v58_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v58_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v56_row))) _v55_row) ((fun (_v59_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v59_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v55_row))) _v54_row))))) _v53_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v60_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v60_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v61_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v61_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v61_row))) _v60_row))))) (scheduleProduct
    _v1_rowCount (fun (_v62_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v62_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v63_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v63_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v62_row)))))) (scheduleProduct _v1_rowCount (fun (_v64_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v64_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v65_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v65_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v64_row)))))) (fun (_v66_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    _v1_rowCount (fun (_v67_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v67_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v68_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v69_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v70_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v70_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v70_row))) _v69_row) ((fun (_v71_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v71_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v69_row))) _v68_row) ((fun (_v72_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v72_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v68_row))) _v67_row))))) _v66_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v73_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v73_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v74_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v75_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v75_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v75_row))) _v74_row) ((fun (_v76_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v76_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v74_row))) _v73_row))))) (scheduleProduct _v1_rowCount (fun (_v77_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v77_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v78_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v78_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v77_row)))))) (fun (_v79_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    _v1_rowCount (fun (_v80_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v80_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v81_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v82_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v83_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v83_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v83_row))) _v82_row) ((fun (_v84_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v84_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v82_row))) _v81_row) ((fun (_v85_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v85_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v81_row))) _v80_row))))) _v79_rewriteNatural))
    (CropProductArithmetic.weighted_product_add _v1_rowCount _v3_weights (fun (_v86_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v87_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v87_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v87_row))) _v86_row) ((fun (_v88_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v88_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v86_row))) (fun (_v89_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v89_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v90_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v90_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v91_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v91_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v91_row))) _v90_row))))) (scheduleProduct
    _v1_rowCount (fun (_v92_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v92_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v93_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v93_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v92_row)))))) (scheduleProduct _v1_rowCount (fun (_v94_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v94_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v95_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v95_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v94_row)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_rowCount (fun (_v96_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v96_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v97_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v98_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v98_row))) _v97_row) ((fun (_v99_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v99_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v97_row))) _v96_row))))) (fun (_v100_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v101_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v101_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v102_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v103_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v103_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v103_row))) _v102_row) ((fun (_v104_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v104_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v102_row))) _v101_row))))) (scheduleProduct _v1_rowCount (fun
    (_v105_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v105_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v106_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v106_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v105_row)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v100_rewriteNatural (scheduleProduct _v1_rowCount (fun (_v107_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v107_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v108_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v108_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v107_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v109_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v109_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v110_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v110_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v110_row))) _v109_row))))) (scheduleProduct
    _v1_rowCount (fun (_v111_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v111_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v112_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v112_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v111_row)))))) (CropProductArithmetic.weighted_product_add
    _v1_rowCount _v3_weights (fun (_v113_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v113_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v113_row))) (fun (_v114_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v114_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v115_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v115_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v116_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v116_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v116_row))) _v115_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (scheduleProduct _v1_rowCount (fun (_v117_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v117_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v118_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v118_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v117_row)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_rowCount (fun (_v119_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v119_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v120_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v120_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v119_row))))) (fun (_v121_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v122_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v122_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v123_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v123_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v123_row))) _v122_row))))) (scheduleProduct
    _v1_rowCount (fun (_v124_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v124_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v125_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v125_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v5_left) _v7_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v124_row)))))) (scheduleProduct _v1_rowCount (fun (_v126_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v126_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v127_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v127_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v126_row)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v128_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v128_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v129_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v129_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v129_row))) _v128_row))))) _v121_rewriteNatural)
    (scheduleProduct _v1_rowCount (fun (_v130_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v130_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v131_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v131_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v130_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (CropProductArithmetic.weighted_product_singleton
    _v1_rowCount _v3_weights _v5_left _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v132_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v132_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v133_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v133_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v133_row))) _v132_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_rowCount (fun (_v134_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v134_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v135_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v135_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v134_row))))) (fun (_v136_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v137_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v137_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v138_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v138_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v138_row))) _v137_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (scheduleProduct _v1_rowCount (fun (_v139_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v139_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v140_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v140_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v6_right) _v8_rightCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v139_row)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v141_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v141_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v142_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v142_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v142_row))) _v141_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) _v136_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (CropProductArithmetic.weighted_product_singleton
    _v1_rowCount _v3_weights _v6_right _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v143_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v143_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v144_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v144_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v144_row))) _v143_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v145_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v145_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v146_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v146_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v146_row))) _v145_row)))))))) (fun
    (_v147_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v148_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v148_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v149_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v149_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v149_row))) _v148_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) _v147_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v150_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v150_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v151_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v151_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v151_row))) _v150_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) (fun (_v152_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v153_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v153_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v154_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v154_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v154_row))) _v153_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) _v152_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v155_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v155_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v156_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v156_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v156_row))) _v155_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))))) (fun (_v157_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v158_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v158_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v159_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v159_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v159_row))) _v158_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) _v157_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v160_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v160_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v161_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v161_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v161_row))) _v160_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) (fun (_v162_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v163_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v163_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v164_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v164_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v164_row))) _v163_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) _v162_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v165_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v165_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v166_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v166_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v166_row))) _v165_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))) (fun (_v167_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v168_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v168_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v169_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v169_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v169_row))) _v168_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) _v167_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v170_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v170_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v171_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v171_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v171_row))) _v170_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v172_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v173_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v173_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v174_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v174_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v174_row))) _v173_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v172_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v175_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v175_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v176_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v176_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v176_row))) _v175_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct _v1_rowCount (fun (_v177_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v177_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v178_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v178_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v178_row))) _v177_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v179_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v179_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v180_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v180_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v180_row))) _v179_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v181_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v181_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v182_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v182_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v182_row))) _v181_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))) (fun (_v183_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v184_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v184_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v185_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v185_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v185_row))) _v184_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))) _v183_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (scheduleProduct _v1_rowCount (fun (_v186_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v186_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v187_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v187_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v187_row))) _v186_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun
    (_v188_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v188_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v189_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v189_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v189_row))) _v188_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))) (fun (_v190_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v191_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v191_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v192_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v192_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v192_row))) _v191_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v193_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v193_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v194_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v194_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v194_row))) _v193_row))))) _v190_rewriteNatural)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v195_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v195_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v196_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v196_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v196_row))) _v195_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v197_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v197_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v198_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v198_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v198_row))) _v197_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))) (fun (_v199_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v200_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v200_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v201_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v201_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v201_row))) _v200_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) _v199_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v202_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v202_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v203_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v203_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v203_row))) _v202_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))) (fun (_v204_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v204_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v205_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v205_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v206_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v206_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v206_row))) _v205_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v207_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v207_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v208_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v208_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v208_row))) _v207_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct _v1_rowCount (fun (_v209_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v209_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v210_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v210_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v210_row))) _v209_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v211_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v211_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v212_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v212_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v212_row))) _v211_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (scheduleProduct _v1_rowCount (fun (_v213_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v213_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v214_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v214_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v214_row))) _v213_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))))) (fun (_v215_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v216_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v216_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v217_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v217_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v217_row))) _v216_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))) _v215_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v218_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v218_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v219_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v219_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v219_row))) _v218_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (fun (_v220_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v221_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v221_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v222_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v222_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v222_row))) _v221_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v220_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (scheduleProduct _v1_rowCount (fun (_v223_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v223_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v224_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v224_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v224_row))) _v223_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (scheduleProduct _v1_rowCount (fun (_v225_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v225_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v226_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v226_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v226_row))) _v225_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v227_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v227_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v228_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v228_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v228_row))) _v227_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (scheduleProduct _v1_rowCount (fun (_v229_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v229_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v230_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v230_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v230_row))) _v229_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v231_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v231_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v232_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v232_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v232_row))) _v231_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v233_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v233_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v234_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v234_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v234_row))) _v233_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))))) (fun (_v235_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v236_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v236_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v237_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v237_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v237_row))) _v236_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) _v235_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v238_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v238_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v239_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v239_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v239_row))) _v238_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v240_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v240_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v241_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v241_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v241_row))) _v240_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) (fun (_v242_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v243_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v243_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v244_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v244_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v244_row))) _v243_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))))) _v242_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v245_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v245_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v246_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v246_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v246_row))) _v245_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) (fun (_v247_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v247_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v248_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v248_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v249_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v249_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v249_row))) _v248_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v250_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v250_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v251_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v251_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v251_row))) _v250_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct _v1_rowCount
    (fun (_v252_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v252_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v253_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v253_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v253_row))) _v252_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v254_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v254_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v255_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v255_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v255_row))) _v254_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v256_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v256_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v257_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v257_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v257_row))) _v256_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) (fun (_v258_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v259_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v259_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v260_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v260_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v260_row))) _v259_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) _v258_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v261_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v261_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v262_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v262_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v262_row))) _v261_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v263_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v264_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v264_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v265_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v265_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v265_row))) _v264_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v263_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v266_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v266_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v267_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v267_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v267_row))) _v266_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (scheduleProduct _v1_rowCount (fun (_v268_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v268_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v269_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v269_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v269_row))) _v268_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v270_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v270_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v271_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v271_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v271_row))) _v270_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v272_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v272_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v273_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v273_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v273_row))) _v272_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v274_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v274_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v275_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v275_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v275_row))) _v274_row)))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v276_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v276_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v277_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v277_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v277_row))) _v276_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))) (fun (_v278_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v279_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v279_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v280_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v280_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v280_row))) _v279_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) _v278_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v281_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v281_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v282_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v282_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v282_row))) _v281_row))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v283_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v283_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v284_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v284_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v284_row))) _v283_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) (fun (_v285_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v286_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v286_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v287_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v287_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v287_row))) _v286_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) _v285_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v288_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v288_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v289_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v289_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v289_row))) _v288_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (scheduleProduct _v1_rowCount (fun (_v290_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v290_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v291_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v291_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v291_row))) _v290_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v292_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v292_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v293_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v293_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v293_row))) _v292_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v294_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v294_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v295_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v295_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v295_row))) _v294_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v296_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v296_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v297_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v297_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v298_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v298_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v298_row))) _v297_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v299_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v299_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v300_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v300_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v300_row))) _v299_row)))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v301_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v301_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v302_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v302_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v302_row))) _v301_row)))))))) (fun
    (_v303_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v304_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v304_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v305_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v305_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v305_row))) _v304_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) _v303_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v306_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v306_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v307_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v307_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v307_row))) _v306_row)))))))) (fun
    (_v308_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v309_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v309_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v310_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v310_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v310_row))) _v309_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) _v308_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v311_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v311_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v312_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v312_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v312_row))) _v311_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) (fun (_v313_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v314_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v314_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v315_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v315_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v315_row))) _v314_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) _v313_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v316_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v316_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v317_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v317_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v317_row))) _v316_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))))) (fun (_v318_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v319_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v319_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v320_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v320_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v320_row))) _v319_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) _v318_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v321_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v321_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v322_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v322_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v322_row))) _v321_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) (fun (_v323_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v324_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v324_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v325_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v325_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v325_row))) _v324_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) _v323_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v326_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v326_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v327_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v327_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v327_row))) _v326_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) (fun (_v328_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v329_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v329_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v330_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v330_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v330_row))) _v329_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) _v328_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v331_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v331_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v332_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v332_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v332_row))) _v331_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (fun (_v333_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v334_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v334_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v335_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v335_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v335_row))) _v334_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v333_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v336_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v336_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v337_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v337_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v337_row))) _v336_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct _v1_rowCount (fun (_v338_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v338_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v339_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v339_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v339_row))) _v338_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v340_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v340_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v341_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v341_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v341_row))) _v340_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v342_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v342_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v343_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v343_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v343_row))) _v342_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (fun (_v344_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v345_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v345_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v346_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v346_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v346_row))) _v345_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) _v344_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct
    _v1_rowCount (fun (_v347_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v347_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v348_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v348_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v348_row))) _v347_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v349_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v349_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v350_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v350_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v350_row))) _v349_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) (fun (_v351_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v352_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v352_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v353_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v353_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v353_row))) _v352_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v354_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v354_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v355_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v355_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v355_row))) _v354_row))))) _v351_rewriteNatural)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v356_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v356_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v357_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v357_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v357_row))) _v356_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v358_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v358_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v359_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v359_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v359_row))) _v358_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) (fun (_v360_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v361_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v361_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v362_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v362_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v362_row))) _v361_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) _v360_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v363_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v363_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v364_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v364_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v364_row))) _v363_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) (fun (_v365_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v365_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v366_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v366_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v367_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v367_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v367_row))) _v366_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v368_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v368_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v369_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v369_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v369_row))) _v368_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct _v1_rowCount (fun (_v370_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v370_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v371_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v371_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v371_row))) _v370_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v372_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v372_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v373_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v373_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v373_row))) _v372_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v374_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v374_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v375_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v375_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v375_row))) _v374_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) (fun (_v376_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v377_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v377_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v378_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v378_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v378_row))) _v377_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) _v376_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v379_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v379_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v380_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v380_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v380_row))) _v379_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) (fun (_v381_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v382_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v382_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v383_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v383_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v383_row))) _v382_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v381_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v384_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v384_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v385_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v385_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v385_row))) _v384_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (scheduleProduct _v1_rowCount (fun (_v386_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v386_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v387_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v387_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v387_row))) _v386_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun
    (_v388_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v388_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v389_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v389_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v389_row))) _v388_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v390_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v390_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v391_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v391_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v391_row))) _v390_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v392_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v392_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v393_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v393_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v393_row))) _v392_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v394_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v394_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v395_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v395_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v395_row))) _v394_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) (fun (_v396_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v397_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v397_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v398_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v398_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v398_row))) _v397_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) _v396_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v399_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v399_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v400_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v400_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v400_row))) _v399_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v401_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v401_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v402_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v402_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v402_row))) _v401_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v403_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v404_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v404_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v405_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v405_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v405_row))) _v404_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) _v403_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v406_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v406_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v407_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v407_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v407_row))) _v406_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v408_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v408_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v409_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v409_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v410_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v410_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v410_row))) _v409_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v411_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v411_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v412_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v412_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v412_row))) _v411_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct _v1_rowCount (fun (_v413_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v413_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v414_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v414_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v414_row))) _v413_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v415_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v415_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v416_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v416_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v416_row))) _v415_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (scheduleProduct _v1_rowCount (fun (_v417_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v417_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v418_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v418_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v418_row))) _v417_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v419_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v420_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v420_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v421_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v421_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v421_row))) _v420_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) _v419_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v422_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v422_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v423_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v423_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v423_row))) _v422_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (fun (_v424_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v425_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v425_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v426_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v426_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v426_row))) _v425_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v424_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (scheduleProduct _v1_rowCount (fun (_v427_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v427_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v428_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v428_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v428_row))) _v427_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (scheduleProduct _v1_rowCount (fun (_v429_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v429_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v430_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v430_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v430_row))) _v429_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v431_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v431_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v432_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v432_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v432_row))) _v431_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (scheduleProduct _v1_rowCount (fun (_v433_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v433_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v434_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v434_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v434_row))) _v433_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v435_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v435_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v436_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v436_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v436_row))) _v435_row)))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v437_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v437_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v438_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v438_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v438_row))) _v437_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (fun (_v439_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v440_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v440_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v441_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v441_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v441_row))) _v440_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) _v439_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v442_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v442_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v443_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v443_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v443_row))) _v442_row))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v444_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v444_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v445_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v445_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v445_row))) _v444_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v446_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v447_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v447_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v448_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v448_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v448_row))) _v447_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) _v446_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v449_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v449_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v450_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v450_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v450_row))) _v449_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (scheduleProduct _v1_rowCount (fun (_v451_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v451_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v452_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v452_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v452_row))) _v451_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v453_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v453_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v454_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v454_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v454_row))) _v453_row)))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v455_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v455_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v456_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v456_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v456_row))) _v455_row))))))) (fun
    (_v457_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v458_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v458_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v459_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v459_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v459_row))) _v458_row))))))))
    _v457_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v460_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v460_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v461_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v461_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v461_row))) _v460_row))))))) (fun
    (_v462_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v462_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v463_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v463_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v464_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v464_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v464_row))) _v463_row))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v465_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v465_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v466_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v466_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v466_row))) _v465_row))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v467_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v467_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v468_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v468_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v468_row))) _v467_row))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v469_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v469_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v470_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v470_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v470_row))) _v469_row)))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v471_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v471_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v472_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v472_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v472_row))) _v471_row))))))) (fun
    (_v473_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v474_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v474_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v475_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v475_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v475_row))) _v474_row))))))) _v473_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (fun (_v476_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v477_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v477_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v478_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v478_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v478_row))) _v477_row)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v476_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v479_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v479_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v480_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v480_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v480_row))) _v479_row))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v481_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v481_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v482_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v482_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v482_row))) _v481_row))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v483_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v483_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v484_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v484_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v484_row))) _v483_row))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v485_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v485_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v486_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v486_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v486_row))) _v485_row)))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v487_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v487_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v488_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v488_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v488_row))) _v487_row))))))) (fun
    (_v489_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v490_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v490_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v491_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v491_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v491_row))) _v490_row))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_leftCopies)) _v489_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v492_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v492_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v493_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v493_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v493_row))) _v492_row))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) (scheduleProduct _v1_rowCount (fun (_v494_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v494_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v495_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v495_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v495_row))) _v494_row)))))) (fun
    (_v496_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v497_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v497_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v498_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v498_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v498_row))) _v497_row))))))) _v496_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) (scheduleProduct _v1_rowCount (fun (_v499_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v499_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v500_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v500_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v500_row))) _v499_row)))))) (fun
    (_v501_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v501_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) (scheduleProduct _v1_rowCount (fun (_v502_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v502_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v503_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v503_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v503_row))) _v502_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v504_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v504_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v505_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v505_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v505_row))) _v504_row)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (scheduleProduct _v1_rowCount (fun (_v506_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v506_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v507_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v507_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v507_row))) _v506_row)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v508_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v508_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v509_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v509_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v509_row))) _v508_row))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))) (scheduleProduct _v1_rowCount (fun (_v510_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v510_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v511_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v511_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v511_row))) _v510_row)))))) (fun
    (_v512_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies))) (scheduleProduct _v1_rowCount (fun (_v513_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v513_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v514_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v514_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v514_row))) _v513_row)))))) _v512_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v515_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (scheduleProduct _v1_rowCount (fun (_v516_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v516_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v517_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v517_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v517_row))) _v516_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v515_rewriteNatural (scheduleProduct _v1_rowCount (fun (_v518_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v518_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v519_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v519_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v519_row))) _v518_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun
    (_v520_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v520_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v521_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v521_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v521_row))) _v520_row)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (scheduleProduct _v1_rowCount (fun (_v522_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v522_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v523_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v523_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v523_row))) _v522_row)))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v524_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v524_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v524_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v525_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v525_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v525_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (fun (_v526_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v526_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (scheduleProduct _v1_rowCount (fun (_v527_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v527_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v527_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v528_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v528_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v529_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v529_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v529_row))) _v528_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_rowCount (fun (_v530_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v530_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v530_row))))) (fun (_v531_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v532_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v532_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v532_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v531_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v5_left) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v6_right) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_rightCopies))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v533_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v533_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v534_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v534_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v534_row))) _v533_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v535_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v535_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v536_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v536_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v536_row))) _v535_row))))) (scheduleProduct
    _v1_rowCount (fun (_v537_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v537_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v538_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v538_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts
    _v4_current) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v537_row)))))) (fun (_v539_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    _v1_rowCount (fun (_v540_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v540_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v540_row))))) _v539_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_rowCount (fun (_v541_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v541_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v542_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v543_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v543_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v543_row))) _v542_row) ((fun (_v544_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v544_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v542_row))) _v541_row))))) (fun (_v545_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    _v1_rowCount (fun (_v546_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v546_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v546_row))))) _v545_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_rowCount (fun (_v547_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v547_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v548_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v549_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v549_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v549_row))) _v548_row) ((fun (_v550_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v550_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v548_row))) _v547_row))))) (fun (_v551_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v551_rewriteNatural (scheduleProduct _v1_rowCount (fun (_v552_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v552_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v553_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v554_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v554_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v554_row))) _v553_row) ((fun (_v555_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v555_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v553_row))) _v552_row))))))) rfl (scheduleProduct _v1_rowCount (fun
    (_v556_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v556_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v556_row)))))
    (CropProductArithmetic.product_pointwise_equal _v1_rowCount (fun (_v557_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v557_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v558_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v559_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v559_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v559_row))) _v558_row) ((fun (_v560_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v560_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v558_row))) _v557_row)))) (fun (_v561_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v561_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v561_row)))) (fun (_v562_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v563_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v564_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v564_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v564_row))) _v563_row) ((fun (_v565_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v565_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v563_row))) _v562_row) (fun (_v566_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights
    _v562_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v567_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v568_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v568_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v568_row))) _v567_row) ((fun (_v569_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v569_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v567_row))) _v562_row))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v562_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v566_rewriteNatural)))) rfl (_v2_originalCounts _v562_row)
    (TriplingAllocationArithmetic.erasure_pointwise_restore _v1_rowCount _v4_current _v2_originalCounts _v562_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v570_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v570_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v571_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v571_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v571_row))) _v570_row))))) (scheduleProduct
    _v1_rowCount (fun (_v572_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v572_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v573_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v573_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts
    _v4_current) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v572_row))))))
    (CropProductArithmetic.weighted_product_add _v1_rowCount _v3_weights (fun (_v574_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v574_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v574_row))) (fun (_v575_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v575_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    _v1_rowCount (fun (_v576_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v576_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v577_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v577_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v577_row))) _v576_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v2_originalCounts _v4_current)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_rowCount (fun (_v578_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v578_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v579_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v579_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts
    _v4_current) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v578_row))))) (fun (_v580_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v581_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v581_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v582_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v582_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v582_row))) _v581_row))))) (scheduleProduct
    _v1_rowCount (fun (_v583_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v583_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v584_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v584_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current) (_v2_originalCounts
    _v4_current) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v583_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct _v1_rowCount (fun (_v585_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v3_weights _v585_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v586_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_rowCount _v586_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_rowCount _v4_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v586_row))) _v585_row))))) _v580_rewriteNatural)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v3_weights _v4_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v2_originalCounts _v4_current))) (CropProductArithmetic.weighted_product_singleton _v1_rowCount _v3_weights _v4_current
    (_v2_originalCounts _v4_current)))))))

theorem triplingPayoffAlignsTheOldDenominatorAndNewWordGain (_v1_previousScale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_additionalScale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_movedDenominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_earlierNumeratorPower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_currentDenominatorPower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (fun (_v6_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v3_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    _v6_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (fun
    (_v7_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))) _v7_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower
    _v5_currentDenominatorPower)))) (fun (_v8_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))) _v8_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_previousScale _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v3_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))) (fun
    (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower
    _v5_currentDenominatorPower)))) _v9_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v3_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))) (fun
    (_v10_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v1_previousScale _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v1_previousScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))) (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v3_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    _v11_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator) (fun (_v12_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v3_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower
    _v5_currentDenominatorPower))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v1_previousScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_previousScale _v3_movedDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_movedDenominator _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    (fun (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower
    _v5_currentDenominatorPower)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v13_rewriteNatural)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)) (fun
    (_v14_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))) _v14_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)) (fun
    (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_previousScale _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale _v1_previousScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)) (fun
    (_v16_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))
    _v16_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v17_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale _v1_previousScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_previousScale
    _v2_additionalScale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v2_additionalScale _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower
    _v5_currentDenominatorPower)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower) (fun (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v18_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (fun (_v19_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower) _v19_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) (fun
    (_v20_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower) _v20_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) (fun
    (_v21_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower) _v21_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) (fun
    (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower) _v22_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator _v5_currentDenominatorPower))) _v4_earlierNumeratorPower) (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower) _v23_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower)) (fun
    (_v24_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v24_rewriteNatural _v4_earlierNumeratorPower)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_previousScale _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower))
    _v4_earlierNumeratorPower)) (fun (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower)))
    _v4_earlierNumeratorPower) _v25_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator _v5_currentDenominatorPower)) _v4_earlierNumeratorPower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator _v5_currentDenominatorPower)) _v4_earlierNumeratorPower) (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator _v5_currentDenominatorPower)) _v4_earlierNumeratorPower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v26_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower
    _v4_earlierNumeratorPower))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower)
    _v4_earlierNumeratorPower)) (fun (_v27_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator _v5_currentDenominatorPower)) _v4_earlierNumeratorPower) _v27_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator _v5_currentDenominatorPower) _v4_earlierNumeratorPower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v5_currentDenominatorPower) _v4_earlierNumeratorPower)
    (fun (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    _v5_currentDenominatorPower) _v4_earlierNumeratorPower)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    _v28_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_movedDenominator _v5_currentDenominatorPower
    _v4_earlierNumeratorPower)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower
    _v4_earlierNumeratorPower)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))) (fun
    (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower
    _v4_earlierNumeratorPower)))) _v29_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))) (fun
    (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v30_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_currentDenominatorPower _v4_earlierNumeratorPower))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v1_previousScale _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale _v1_previousScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_currentDenominatorPower _v4_earlierNumeratorPower))) (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))
    _v31_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v2_additionalScale) (fun (_v32_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v2_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v32_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower
    _v4_earlierNumeratorPower))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale _v1_previousScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_previousScale _v2_additionalScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_additionalScale _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_currentDenominatorPower _v4_earlierNumeratorPower)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower
    _v4_earlierNumeratorPower))) (fun (_v33_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower
    _v4_earlierNumeratorPower)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale _v33_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)) (fun
    (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_currentDenominatorPower _v4_earlierNumeratorPower))) _v34_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)) (fun
    (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v35_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower
    _v4_earlierNumeratorPower))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_previousScale _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v1_previousScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)) (fun
    (_v36_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))
    _v36_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v3_movedDenominator) (fun (_v37_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    _v3_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower
    _v4_earlierNumeratorPower)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v37_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v1_previousScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_previousScale _v3_movedDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_movedDenominator _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_currentDenominatorPower _v4_earlierNumeratorPower))) (fun (_v38_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale _v38_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))
    (fun (_v39_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_currentDenominatorPower _v4_earlierNumeratorPower))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator _v39_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower
    _v4_earlierNumeratorPower) (fun (_v40_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_currentDenominatorPower _v4_earlierNumeratorPower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale _v40_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v5_currentDenominatorPower _v4_earlierNumeratorPower)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))) (fun (_v41_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))))
    _v41_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    _v3_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))) (fun
    (_v42_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v42_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale _v3_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v2_additionalScale _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))) (fun (_v43_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    _v3_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    _v43_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale _v3_movedDenominator) (fun (_v44_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_additionalScale
    _v3_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v44_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower)))))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator _v2_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_additionalScale _v3_movedDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_earlierNumeratorPower _v5_currentDenominatorPower))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_movedDenominator _v2_additionalScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_previousScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_earlierNumeratorPower _v5_currentDenominatorPower))))))))

theorem triplingTransportsTheLivePayoffWithTheActualWordGain (_v1_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_movedNumerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_movedDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_previousScale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_additionalScale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_currentNumeratorPower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_earlierNumeratorPower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_currentDenominatorPower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_earlierDenominatorPower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_earlierNumeratorPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_earlierNumeratorPower)) (_v12_earlierDenominatorPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v10_earlierDenominatorPower)) (_v13_numeratorExchange :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator _v7_currentNumeratorPower) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v8_earlierNumeratorPower))) (_v14_denominatorExchange :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_movedDenominator _v9_currentDenominatorPower) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v10_earlierDenominatorPower))) (_v15_predecessorPayoff :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_previousScale _v4_movedDenominator))) (_v16_poweredTriplingRate : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_currentNumeratorPower _v10_earlierDenominatorPower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v9_currentDenominatorPower)))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) _v2_denominator)) :=
  (MidpointPayoff.positiveProductLECancel _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale) _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_earlierNumeratorPower _v10_earlierDenominatorPower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_earlierNumeratorPower
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v10_earlierDenominatorPower _v11_earlierNumeratorPositive _v12_earlierDenominatorPositive) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v4_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v9_currentDenominatorPower))) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v10_earlierDenominatorPower)) _v17_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_currentNumeratorPower _v10_earlierDenominatorPower)) (fun
    (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v18_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v4_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v9_currentDenominatorPower))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v4_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_currentNumeratorPower _v10_earlierDenominatorPower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v9_currentDenominatorPower)) _v15_predecessorPayoff _v16_poweredTriplingRate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v10_earlierDenominatorPower)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v10_earlierDenominatorPower)) (fun (_v19_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v19_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v10_earlierDenominatorPower)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_currentNumeratorPower _v10_earlierDenominatorPower))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator _v7_currentNumeratorPower) _v10_earlierDenominatorPower)
    (fun (_v20_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_earlierNumeratorPower _v10_earlierDenominatorPower))
    _v20_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v8_earlierNumeratorPower) _v10_earlierDenominatorPower) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v10_earlierDenominatorPower)) _v21_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v8_earlierNumeratorPower) _v10_earlierDenominatorPower) (fun
    (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v8_earlierNumeratorPower) _v10_earlierDenominatorPower))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v10_earlierDenominatorPower)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_numerator
    _v8_earlierNumeratorPower _v10_earlierDenominatorPower)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator _v7_currentNumeratorPower) _v10_earlierDenominatorPower)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v8_earlierNumeratorPower) (fun (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v8_earlierNumeratorPower) _v10_earlierDenominatorPower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v23_rewriteNatural _v10_earlierDenominatorPower))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator _v7_currentNumeratorPower) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    _v7_currentNumeratorPower) (fun (_v24_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_movedNumerator _v7_currentNumeratorPower))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    _v8_earlierNumeratorPower) _v13_numeratorExchange))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_currentNumeratorPower _v10_earlierDenominatorPower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_movedNumerator _v7_currentNumeratorPower
    _v10_earlierDenominatorPower)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) _v2_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_earlierNumeratorPower
    _v10_earlierDenominatorPower)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v10_earlierDenominatorPower)) _v8_earlierNumeratorPower)
    (fun (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v4_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v9_currentDenominatorPower))) _v25_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_movedDenominator _v9_currentDenominatorPower))
    _v8_earlierNumeratorPower) (fun (_v26_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v4_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_additionalScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_earlierNumeratorPower _v9_currentDenominatorPower))) _v26_rewriteNatural))
    (triplingPayoffAlignsTheOldDenominatorAndNewWordGain _v5_previousScale _v6_additionalScale _v4_movedDenominator
    _v8_earlierNumeratorPower _v9_currentDenominatorPower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v10_earlierDenominatorPower))
    _v8_earlierNumeratorPower) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_movedDenominator _v9_currentDenominatorPower) (fun (_v27_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_movedDenominator _v9_currentDenominatorPower))
    _v8_earlierNumeratorPower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale) _v27_rewriteNatural)
    _v8_earlierNumeratorPower))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator
    _v10_earlierDenominatorPower) _v14_denominatorExchange)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) _v2_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_earlierNumeratorPower
    _v10_earlierDenominatorPower)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale) _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_earlierDenominatorPower _v8_earlierNumeratorPower)) (fun
    (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v10_earlierDenominatorPower))
    _v8_earlierNumeratorPower) _v28_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) _v2_denominator) _v10_earlierDenominatorPower) _v8_earlierNumeratorPower) (fun (_v29_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v10_earlierDenominatorPower)) _v8_earlierNumeratorPower)
    _v29_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v10_earlierDenominatorPower)) (fun
    (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v10_earlierDenominatorPower))
    _v8_earlierNumeratorPower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v30_rewriteNatural _v8_earlierNumeratorPower)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale) _v2_denominator)
    _v10_earlierDenominatorPower) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale) _v2_denominator)
    _v10_earlierDenominatorPower) (fun (_v31_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v31_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) _v2_denominator) _v10_earlierDenominatorPower))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v10_earlierDenominatorPower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) _v2_denominator _v10_earlierDenominatorPower))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) _v2_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_earlierDenominatorPower
    _v8_earlierNumeratorPower)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale
    _v6_additionalScale) _v2_denominator) _v10_earlierDenominatorPower _v8_earlierNumeratorPower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale) _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_earlierNumeratorPower _v10_earlierDenominatorPower)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_earlierDenominatorPower _v8_earlierNumeratorPower) (fun (_v32_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale) _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_earlierDenominatorPower _v8_earlierNumeratorPower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_previousScale _v6_additionalScale) _v2_denominator)
    _v32_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_earlierNumeratorPower
    _v10_earlierDenominatorPower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v10_earlierDenominatorPower
    _v8_earlierNumeratorPower))))))

theorem midpointTransportsThePaidSquareBackToTheLiveRateProducts (_v1_numerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v3_oldNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_oldDenominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_oldAllowance : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_borrowedSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_oldResult :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_selectedWords : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_countAllowance : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_currentNumerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_earlierNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v12_currentDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_earlierDenominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_earlierNumeratorPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v11_earlierNumerator)) (_v15_earlierDenominatorPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_earlierDenominator)) (_v16_numeratorExchange :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator _v10_currentNumerator) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v11_earlierNumerator))) (_v17_denominatorExchange :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldDenominator _v12_currentDenominator) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator _v13_earlierDenominator))) (_v18_oldPayoff :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_oldNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_oldResult _v5_oldAllowance) _v4_oldDenominator))) (_v19_squaredPayoff :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v10_currentNumerator) _v13_earlierDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_countAllowance
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_selectedWords (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_earlierNumerator _v12_currentDenominator)))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    _v1_numerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_oldResult _v5_oldAllowance)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_countAllowance (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v8_selectedWords (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v2_denominator)) :=
  (triplingTransportsTheLivePayoffWithTheActualWordGain (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    _v1_numerator) _v2_denominator _v3_oldNumerator _v4_oldDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_oldResult _v5_oldAllowance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_countAllowance
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_selectedWords (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v10_currentNumerator) _v11_earlierNumerator
    _v12_currentDenominator _v13_earlierDenominator _v14_earlierNumeratorPositive _v15_earlierDenominatorPositive (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v11_earlierNumerator)) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_borrowedSide _v10_currentNumerator)) _v20_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_oldNumerator _v10_currentNumerator)) (fun (_v21_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v10_currentNumerator)) _v21_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator _v10_currentNumerator)) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_oldNumerator _v10_currentNumerator)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v10_currentNumerator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v3_oldNumerator) _v10_currentNumerator) (fun
    (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator _v10_currentNumerator)) _v23_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v3_oldNumerator) _v10_currentNumerator) (fun
    (_v24_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v3_oldNumerator) _v10_currentNumerator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_oldNumerator _v10_currentNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_borrowedSide
    _v3_oldNumerator _v10_currentNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v10_currentNumerator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator _v6_borrowedSide) _v10_currentNumerator) (fun
    (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v3_oldNumerator) _v10_currentNumerator)
    _v25_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v3_oldNumerator) (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    _v3_oldNumerator) _v10_currentNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v26_rewriteNatural
    _v10_currentNumerator))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator _v6_borrowedSide)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v6_borrowedSide _v3_oldNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_borrowedSide _v10_currentNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_oldNumerator
    _v6_borrowedSide _v10_currentNumerator)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v11_earlierNumerator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator
    _v10_currentNumerator) (fun (_v27_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator _v10_currentNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v27_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v11_earlierNumerator) _v16_numeratorExchange))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    _v1_numerator) _v11_earlierNumerator) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_borrowedSide _v11_earlierNumerator)) (fun (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v11_earlierNumerator)) _v28_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator) (fun
    (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v11_earlierNumerator)) _v29_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator) (fun
    (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v30_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numerator _v11_earlierNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_borrowedSide _v1_numerator
    _v11_earlierNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v11_earlierNumerator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v6_borrowedSide) _v11_earlierNumerator) (fun
    (_v31_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator) _v31_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    _v1_numerator) (fun (_v32_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v32_rewriteNatural _v11_earlierNumerator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v6_borrowedSide)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v6_borrowedSide _v1_numerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_borrowedSide _v11_earlierNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_numerator
    _v6_borrowedSide _v11_earlierNumerator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator) (fun
    (_v33_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v33_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_borrowedSide _v11_earlierNumerator)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numerator _v11_earlierNumerator)) (fun (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator) _v34_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_borrowedSide _v1_numerator _v11_earlierNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_borrowedSide _v11_earlierNumerator)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    _v1_numerator) _v11_earlierNumerator) (fun (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v11_earlierNumerator)) _v35_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator) (fun
    (_v36_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v36_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numerator _v11_earlierNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_borrowedSide _v1_numerator
    _v11_earlierNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v11_earlierNumerator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v6_borrowedSide) _v11_earlierNumerator) (fun
    (_v37_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator) _v37_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide
    _v1_numerator) (fun (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_borrowedSide _v1_numerator) _v11_earlierNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_rewriteNatural _v11_earlierNumerator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v6_borrowedSide)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v6_borrowedSide _v1_numerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_borrowedSide _v11_earlierNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_numerator
    _v6_borrowedSide _v11_earlierNumerator))))))) _v17_denominatorExchange _v18_oldPayoff _v19_squaredPayoff)

theorem theActualCurrentRowMultiplicityFitsTheAllocatedBlockTotal (_v1_rowCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_copies : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_rowCount)) (_v3_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_rowCount)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v2_copies _v3_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_rowCount _v2_copies)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v5_copies : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_trialBound)), (∀ (_v6_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_trialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (_v5_copies _v6_row) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v4_trialBound _v5_copies))))) (fun (_v7_copies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v7_copies _v8_row) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_copies)) _v8_row))) (fun (_v9_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previousTrial : (∀ (_v10_copies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_previousTrialBound)),
    (∀ (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v10_copies _v11_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound _v10_copies))))) => (fun (_v13_copies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) => (fun (_v14_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v15_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v15_tailIndex))))) (fun (_v16_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v13_copies
    _v14_row) _v16_rewriteNatural)) (xmlSumElim% ((fun (_v17_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound) = _v14_row)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound) (fun (_v18_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v13_copies _v18_replaceCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v19_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v19_tailIndex))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v20_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v21_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v21_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound)) (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v9_previousTrialBound (fun (_v22_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) =>
    (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v22_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v23_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v23_tailIndex)))))) (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound)))) _v14_row _v17_firstIndex))) ((fun (_v25_laterIndex : (PSigma (fun (_v24_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v24_tailOrdinal) = _v14_row)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound (PSigma.fst
    _v25_laterIndex)) (fun (_v26_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v13_copies _v26_replaceCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v27_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v27_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v9_previousTrialBound (PSigma.fst _v25_laterIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v9_previousTrialBound (fun (_v28_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) =>
    (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v28_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v29_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v29_tailIndex))))) (_v12_previousTrial (fun
    (_v30_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v30_tailIndex))) (PSigma.fst _v25_laterIndex))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v9_previousTrialBound (fun (_v31_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) =>
    (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v31_tailIndex))))) (fun
    (_v32_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v32_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v33_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v33_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v34_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v34_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v35_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v35_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v9_previousTrialBound (fun (_v36_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) =>
    (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v36_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v37_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v9_previousTrialBound (fun (_v38_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) =>
    (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v38_tailIndex))))))) _v14_row
    (PSigma.snd _v25_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v9_previousTrialBound
    _v14_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v13_copies) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v13_copies) (fun (_v39_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v39_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v13_copies))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v13_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v9_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_previousTrialBound (fun (_v40_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previousTrialBound)) => (_v13_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previousTrialBound _v40_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v9_previousTrialBound _v13_copies))))))) _v1_rowCount) _v2_copies
    _v3_row)

def boundedCatalyticMidpointSecondExactCaseDataAtOrder (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K :
    Type) (_v3_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v10_allocation : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v8_multiplicities) _v1_block) ((∀ (_v9_supportedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_supportedRow)) → ((_v8_multiplicities _v9_supportedRow) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop))
    : Prop))) (_v11_leftEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) (_v12_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v13_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v15_rightCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v16_wordCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v37_midpointData : (And (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v11_leftEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v12_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_radius) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))
    = (PSigma.fst ((PSigma.fst _v6_recipe) _v11_leftEarlier))) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) =
    (PSigma.fst ((PSigma.fst _v6_recipe) _v12_rightEarlier))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier))) _v13_radius)) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))
    _v13_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v12_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier))))))))))))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v14_leftCopies _v15_rightCopies) = (_v8_multiplicities _v7_position)) (And
    (_v16_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position) (fun (_v17_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v18_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v14_leftCopies)) ((fun (_v19_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v20_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v15_rightCopies)) ((fun (_v21_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v12_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier)))))) (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier))))) _v14_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier))))) _v15_rightCopies)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun
    (_v22_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (xmlSumElim% ((fun (_v23_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v22_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v24_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v22_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v22_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v22_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v25_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v22_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier))) => _v14_leftCopies)) ((fun (_v26_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v22_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v22_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier))))) (xmlSumElim% ((fun (_v27_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v22_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier))) => _v15_rightCopies)) ((fun (_v28_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v22_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v22_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier))))))) _v1_block) ((∀ (_v29_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v29_position)) → (((fun (_v30_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v31_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v30_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v32_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v30_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v30_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v30_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v33_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v30_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier))) => _v14_leftCopies)) ((fun (_v34_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v30_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v30_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier))))) (xmlSumElim% ((fun (_v35_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v30_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier))) => _v15_rightCopies)) ((fun (_v36_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v30_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v30_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier)))))) _v29_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))))
    (_v38_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v39_successorPosition : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) (_v40_midpointPayoff :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v16_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v14_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v15_rightCopies))))) (_v41_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v56_dividesWithWitness :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v42_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v43_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v43_row))))) _v42_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v44_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v45_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v46_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v46_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v46_row))) _v45_row) ((fun (_v47_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v47_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier) _v14_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v45_row))) _v44_row) ((fun
    (_v48_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v48_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier) _v15_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v44_row))) _v42_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v49_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v50_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v50_row))))) _v49_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v51_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v52_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v53_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v53_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v53_row))) _v52_row) ((fun (_v54_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v54_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier) _v14_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v52_row))) _v51_row) ((fun
    (_v55_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v55_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier) _v15_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v51_row))) _v49_row))))))))
    (_v57_rightCase : ((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) :
    Prop)) (_v58_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))) :
    (CatalyticPrefixDataAtBlockAtOrder _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (midpointTheActualMixAlwaysSupportsTheOneByOneResultAtBlock _v1_block _v2_K _v3_ring (PSigma.fst _v4_order)
    _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe)
    _v8_multiplicities) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v59_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v60_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v60_row))))) _v59_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v59_row)))))) (fun (_v61_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v62_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v63_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v63_row))))) _v62_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v62_row))))) _v61_rewriteNatural))
    (midpointRoundingPaysTheRequiredSuccessorRate (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v64_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v65_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v65_row))))) _v64_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v64_row))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun
    (_v66_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v67_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v67_row))))) _v66_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v66_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) _v41_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (_v8_multiplicities _v7_position) _v1_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (_v8_multiplicities _v7_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v8_multiplicities) _v1_block (theActualCurrentRowMultiplicityFitsTheAllocatedBlockTotal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v8_multiplicities _v7_position) (And.left _v10_allocation))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (_v8_multiplicities _v7_position) _v1_block (aNonzeroTriplingCountHasAPositiveSuccessor (_v8_multiplicities _v7_position)
    _v57_rightCase) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (_v8_multiplicities _v7_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v8_multiplicities) _v1_block (theActualCurrentRowMultiplicityFitsTheAllocatedBlockTotal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v8_multiplicities _v7_position) (And.left
    _v10_allocation)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))))
    (fun (_v68_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v68_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v69_theCurrentFiniteOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v69_theCurrentFiniteOrdinal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v69_theCurrentFiniteOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v70_thePreviousFiniteOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v71_thePreviousOrdinalIsAtMostItsSuccessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v70_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v70_thePreviousFiniteOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v70_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v70_thePreviousFiniteOrdinal)
    _v71_thePreviousOrdinalIsAtMostItsSuccessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))))) _v58_leftCase) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v72_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v72_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (CropProductArithmetic.mul_one (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v73_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v41_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_resultSide
    _v74_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))) (fun (_v75_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v75_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v76_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v76_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v16_wordCount))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)))
    (fun (_v77_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v77_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v78_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v79_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v79_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v16_wordCount))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)))))))))
    (midpointTransportsThePaidSquareBackToTheLiveRateProducts (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v80_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v81_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v81_row))))) _v80_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v80_row))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v82_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v83_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v83_row))))) _v82_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v82_row))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v84_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v85_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v85_row))))) _v84_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v86_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v87_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v88_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v88_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v88_row))) _v87_row) ((fun (_v89_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v89_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier) _v14_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v87_row))) _v86_row) ((fun
    (_v90_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v90_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier) _v15_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v86_row))) _v84_row)))))
    (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v91_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v92_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v92_row))))) _v91_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v93_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v94_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v95_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v95_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v95_row))) _v94_row) ((fun (_v96_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v96_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier) _v14_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v94_row))) _v93_row) ((fun
    (_v97_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v97_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier) _v15_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v93_row))) _v91_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) _v41_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v7_position)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v15_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v7_position)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v15_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_rightCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_leftCopies) (And.left (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) _v11_leftEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v15_rightCopies) (And.left (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) _v12_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v15_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_leftCopies) (And.left (And.right (And.right (And.right ((And.left
    (PSigma.snd _v6_recipe)) _v11_leftEarlier)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_rightCopies) (And.left (And.right (And.right (And.right
    ((And.left (PSigma.snd _v6_recipe)) _v12_rightEarlier))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v98_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v99_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v99_row))))) _v98_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v98_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_rightCopies))) (fun (_v100_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v101_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v102_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v102_row))))) _v101_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v103_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v104_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v105_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v105_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v105_row))) _v104_row)
    ((fun (_v106_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v106_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier) _v14_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v104_row))) _v103_row) ((fun
    (_v107_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v107_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier) _v15_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v103_row))) _v101_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position)))) _v100_rewriteNatural))
    (midpointTheTwoEarlierCopyInsertionsGiveTheExactWeightedProductExchange (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v8_multiplicities (fun (_v108_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v108_row))))) _v7_position _v11_leftEarlier _v12_rightEarlier _v14_leftCopies _v15_rightCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v109_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v110_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v110_row))))) _v109_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v109_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_rightCopies))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v111_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v112_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v112_row))))) _v111_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v111_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_rightCopies)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v113_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v114_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v114_row))))) _v113_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v113_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v15_rightCopies))) (fun (_v115_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v116_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v117_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v117_row))))) _v116_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v118_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v119_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v120_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v120_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v120_row))) _v119_row) ((fun
    (_v121_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v121_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_leftEarlier) _v14_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v119_row))) _v118_row) ((fun
    (_v122_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v122_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v12_rightEarlier) _v15_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v118_row))) _v116_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position)))) _v115_rewriteNatural))
    (midpointTheTwoEarlierCopyInsertionsGiveTheExactWeightedProductExchange (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v8_multiplicities (fun (_v123_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v123_row))))) _v7_position _v11_leftEarlier _v12_rightEarlier _v14_leftCopies _v15_rightCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v124_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v125_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v125_row))))) _v124_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v124_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_rightCopies))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v126_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v127_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v127_row))))) _v126_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v126_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_rightCopies)))) _v56_dividesWithWitness (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_wordCount (fun (_v128_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v7_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v15_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v128_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v12_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position))))))) (midpointThePublishedCubicPayoffPaysTheExactSquaredRowFactors (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier)))) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v12_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier)))) (_v8_multiplicities
    _v7_position) _v14_leftCopies _v15_rightCopies _v16_wordCount _v40_midpointPayoff)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v16_wordCount)) (fun (_v129_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v129_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v16_wordCount)))) rfl _v16_wordCount (positiveSideIsSuccessorOfPredecessor _v16_wordCount
    (midpointPublishedWeightedBucketHasAPositiveSelectedCount (_v8_multiplicities _v7_position) _v14_leftCopies _v15_rightCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v12_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v12_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_leftEarlier))))) _v16_wordCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v12_rightEarlier)))) (And.left (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) _v11_leftEarlier)))) (And.left
    (And.right (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) _v12_rightEarlier)))))) (And.left (And.right (And.right
    (And.right _v37_midpointData)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v130_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v131_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v131_row))))) _v130_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v130_row)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v132_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v133_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v133_row))))) _v132_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v132_row)))))) (fun (_v134_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v135_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v136_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v136_row))))) _v135_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v135_row)))))) _v134_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun (_v137_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v138_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v139_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v139_row))))) _v138_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v138_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v137_rewriteNatural) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v140_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v141_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v141_row))))) _v140_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v140_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v142_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v142_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v143_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v143_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_addition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v144_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) _v144_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor))) (fun (_v145_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v145_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_predecessor))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v146_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v147_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v147_row))))) _v146_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v146_row)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor)) (fun (_v148_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_predecessor))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v149_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v150_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v150_row))))) _v149_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v149_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v148_rewriteNatural))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v151_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v152_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v152_row))))) _v151_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v151_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v39_successorPosition)))))))

theorem midpointBorrowedSideFitsOnlyWhenItsQuotientIsPositive (_v1_producedSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_borrowedPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v3_fits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_borrowedPredecessor) _v1_producedSide)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))) :=
  (aNonzeroTriplingCountHasAPositiveSuccessor (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)) (fun
    (_v4_wouldBeZero : ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v2_borrowedPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_borrowedPredecessor) (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    _v1_producedSide _v2_borrowedPredecessor))) _v2_borrowedPredecessor (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_producedSide (fun (_v5_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor) _v5_rewriteNatural)) _v3_fits (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)))) (fun (_v6_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_producedSide _v6_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))) (fun
    (_v7_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_producedSide _v7_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))) (fun
    (_v8_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_producedSide _v8_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder_value _v1_producedSide _v2_borrowedPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_borrowedPredecessor)) (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    _v1_producedSide _v2_borrowedPredecessor)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (fun (_v9_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_rewriteNatural (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)) (fun
    (_v10_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_borrowedPredecessor)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_wouldBeZero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_borrowedPredecessor)) (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    _v1_producedSide _v2_borrowedPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_rewriteNatural (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)))))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_borrowedPredecessor)))) (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    _v1_producedSide _v2_borrowedPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    _v1_producedSide _v2_borrowedPredecessor)))) (fun (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    _v12_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v13_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v13_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))))
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))))
    _v2_borrowedPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder_countdown _v1_producedSide
    _v2_borrowedPredecessor))))))

theorem midpointWholeBorrowedCopiesLoseAtMostAFactorOfTwo (_v1_producedSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_borrowedPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_fits :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_borrowedPredecessor) _v1_producedSide)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_producedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_borrowedPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (fun
    (_v4_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v1_producedSide _v4_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_producedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (fun (_v5_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_producedSide
    _v5_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_producedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) _v2_borrowedPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))) (fun
    (_v6_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v6_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))
    _v2_borrowedPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    _v2_borrowedPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)))) (fun (_v7_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    _v7_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))))
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))))
    _v2_borrowedPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder_countdown _v1_producedSide
    _v2_borrowedPredecessor))) _v1_producedSide (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_producedSide (fun
    (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_rewriteNatural _v1_producedSide)) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder_value _v1_producedSide _v2_borrowedPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) _v2_borrowedPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)))
    (MidpointBasis.midpointOrdinalAtMostItsSuccessor _v2_borrowedPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)) (fun (_v10_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v11_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    _v1_producedSide _v2_borrowedPredecessor))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (midpointBorrowedSideFitsOnlyWhenItsQuotientIsPositive _v1_producedSide _v2_borrowedPredecessor _v3_fits))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v12_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v13_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_rewriteNatural))) rfl (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    _v1_producedSide _v2_borrowedPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_borrowedPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide _v2_borrowedPredecessor))
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_producedSide
    _v2_borrowedPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_borrowedPredecessor)))

theorem boundedCatalyticMidpointThirdCaseCostBeforeTransportAtBlockAtOrder (_v1_block :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v3_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v2_order _v3_steps))
    (_v5_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) (_v6_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)))
    (_v8_allocation : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v6_multiplicities) _v1_block) ((∀ (_v7_supportedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v7_supportedRow)) → ((_v6_multiplicities _v7_supportedRow) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop))
    : Prop))) (_v9_leftEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) (_v10_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)))
    (_v11_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_rightCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v14_wordCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v35_midpointData : (And (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v9_leftEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v10_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v11_radius) (And ((PSigma.fst ((PSigma.fst _v4_recipe) _v5_position))
    = (PSigma.fst ((PSigma.fst _v4_recipe) _v9_leftEarlier))) (And ((PSigma.fst ((PSigma.fst _v4_recipe) _v5_position)) =
    (PSigma.fst ((PSigma.fst _v4_recipe) _v10_rightEarlier))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v4_recipe)
    _v5_position))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier))) _v11_radius)) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v4_recipe) _v5_position)))
    _v11_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v5_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v5_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v10_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier))))))))))))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies) = (_v6_multiplicities _v5_position)) (And
    (_v14_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v5_position) (fun (_v15_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v16_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v12_leftCopies)) ((fun (_v17_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v18_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v13_rightCopies)) ((fun (_v19_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v10_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier)))))) (_v6_multiplicities
    _v5_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (_v6_multiplicities _v5_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v14_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier))))) _v12_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier))))) _v13_rightCopies)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun
    (_v20_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (xmlSumElim% ((fun (_v21_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v22_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v20_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) _v5_position)) → False) : Prop)) => (_v6_multiplicities _v20_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position)))) (xmlSumElim% ((fun (_v23_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier))) => _v12_leftCopies)) ((fun (_v24_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier))))) (xmlSumElim% ((fun (_v25_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier))) => _v13_rightCopies)) ((fun (_v26_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier))))))) _v1_block) ((∀ (_v27_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) _v27_position)) → (((fun (_v28_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v29_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v28_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) _v5_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v30_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v28_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) _v5_position)) → False) : Prop)) => (_v6_multiplicities _v28_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v28_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position)))) (xmlSumElim% ((fun (_v31_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v28_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier))) => _v12_leftCopies)) ((fun (_v32_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v28_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v28_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier))))) (xmlSumElim% ((fun (_v33_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v28_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier))) => _v13_rightCopies)) ((fun (_v34_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v28_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v28_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier)))))) _v27_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))))
    (_v36_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) (_v37_midpointPayoff : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v4_recipe) _v5_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v12_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v13_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v5_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v6_multiplicities
    _v5_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v14_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v12_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v13_rightCopies))))) (_v38_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v53_dividesWithWitness :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (fun (_v39_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v40_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v40_row))))) _v39_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v41_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v42_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v43_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v43_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v43_row))) _v42_row) ((fun (_v44_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v44_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v42_row))) _v41_row) ((fun (_v45_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v45_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v41_row))) _v39_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v36_predecessor)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v46_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v47_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v47_row))))) _v46_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v48_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v49_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v50_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v50_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v50_row))) _v49_row) ((fun (_v51_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v51_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v49_row))) _v48_row) ((fun (_v52_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v52_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v48_row))) _v46_row))))))))
    (_v54_rightCase : ((((_v6_multiplicities _v5_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) :
    Prop)) (_v55_rightCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))))
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (fun (_v56_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v57_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v57_row))))) _v56_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v56_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v36_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v58_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v59_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v59_row))))) _v58_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_multiplicities _v58_row))))))) :=
  (midpointRoundingPaysTheRequiredSuccessorRate (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    (fun (_v60_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v61_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v61_row))))) _v60_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v60_row))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun
    (_v62_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v63_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v63_row))))) _v62_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v62_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v36_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position)) _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (_v6_multiplicities _v5_position) _v1_block (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (_v6_multiplicities _v5_position) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v6_multiplicities) _v1_block
    (theActualCurrentRowMultiplicityFitsTheAllocatedBlockTotal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v6_multiplicities _v5_position) (And.left _v8_allocation)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v6_multiplicities _v5_position) _v1_block
    (aNonzeroTriplingCountHasAPositiveSuccessor (_v6_multiplicities _v5_position) _v54_rightCase)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (_v6_multiplicities _v5_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v6_multiplicities) _v1_block (theActualCurrentRowMultiplicityFitsTheAllocatedBlockTotal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v6_multiplicities _v5_position) (And.left
    _v8_allocation)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))
    (fun (_v64_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v64_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position))))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position)))) (fun (_v65_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v65_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position))))))))) (midpointWholeBorrowedCopiesLoseAtMostAFactorOfTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position)) (fun (_v66_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v66_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))))
    _v55_rightCase (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position)))) (fun (_v67_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v67_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position)) (positiveSideIsSuccessorOfPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position)) (positiveSideIsSuccessorOfPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v68_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v69_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v38_resultSide
    _v69_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))) (fun (_v70_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v70_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v71_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v71_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))
    (fun (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v72_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v73_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v74_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))))))))
    (midpointTransportsThePaidSquareBackToTheLiveRateProducts (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v75_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v76_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v76_row))))) _v75_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_multiplicities _v75_row))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v77_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v78_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v78_row))))) _v77_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_multiplicities _v77_row))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v79_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v80_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v80_row))))) _v79_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v81_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v82_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v83_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v83_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v83_row))) _v82_row) ((fun (_v84_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v84_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v82_row))) _v81_row) ((fun (_v85_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v85_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v81_row))) _v79_row)))))
    (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v86_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v87_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v87_row))))) _v86_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v88_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v89_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v90_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v90_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v90_row))) _v89_row) ((fun (_v91_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v91_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v89_row))) _v88_row) ((fun (_v92_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v92_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v88_row))) _v86_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v36_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position)) _v38_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v5_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_multiplicities _v5_position)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v5_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_multiplicities _v5_position)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_rightCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_leftCopies) (And.left (And.right (And.right ((And.left (PSigma.snd _v4_recipe)) _v9_leftEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_rightCopies) (And.left (And.right (And.right ((And.left (PSigma.snd _v4_recipe)) _v10_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_leftCopies) (And.left (And.right (And.right (And.right ((And.left
    (PSigma.snd _v4_recipe)) _v9_leftEarlier)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_rightCopies) (And.left (And.right (And.right (And.right
    ((And.left (PSigma.snd _v4_recipe)) _v10_rightEarlier))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v93_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v94_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v94_row))))) _v93_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_multiplicities _v93_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_rightCopies))) (fun (_v95_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (fun (_v96_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v97_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v97_row))))) _v96_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v98_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v99_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v100_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v100_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v100_row))) _v99_row) ((fun
    (_v101_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v101_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v99_row))) _v98_row) ((fun
    (_v102_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v102_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row))) _v96_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v5_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v5_position)))) _v95_rewriteNatural))
    (midpointTheTwoEarlierCopyInsertionsGiveTheExactWeightedProductExchange (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) _v6_multiplicities (fun (_v103_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v103_row))))) _v5_position _v9_leftEarlier _v10_rightEarlier _v12_leftCopies _v13_rightCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (fun (_v104_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v105_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v105_row))))) _v104_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v104_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_rightCopies))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v106_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v107_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v107_row))))) _v106_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_multiplicities _v106_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_rightCopies)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (fun (_v108_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v109_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v109_row))))) _v108_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v108_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_rightCopies))) (fun (_v110_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v111_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v112_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v112_row))))) _v111_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v113_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v114_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v115_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v115_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v115_row))) _v114_row) ((fun
    (_v116_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v116_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v114_row))) _v113_row) ((fun
    (_v117_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v117_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v113_row))) _v111_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v5_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v5_position)))) _v110_rewriteNatural))
    (midpointTheTwoEarlierCopyInsertionsGiveTheExactWeightedProductExchange (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) _v6_multiplicities (fun (_v118_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v118_row))))) _v5_position _v9_leftEarlier _v10_rightEarlier _v12_leftCopies _v13_rightCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (fun (_v119_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v120_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v120_row))))) _v119_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v119_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_rightCopies))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v121_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v122_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v122_row))))) _v121_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_multiplicities _v121_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_rightCopies)))) _v53_dividesWithWitness (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_wordCount (fun (_v123_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v4_recipe) _v5_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v6_multiplicities _v5_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v6_multiplicities
    _v5_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v123_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v12_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v10_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v5_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v6_multiplicities _v5_position))))))) (midpointThePublishedCubicPayoffPaysTheExactSquaredRowFactors (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v4_recipe) _v5_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v5_position)))) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier)))) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v10_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier)))) (_v6_multiplicities
    _v5_position) _v12_leftCopies _v13_rightCopies _v14_wordCount _v37_midpointPayoff)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (fun (_v124_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v124_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount)))) rfl _v14_wordCount (positiveSideIsSuccessorOfPredecessor _v14_wordCount
    (midpointPublishedWeightedBucketHasAPositiveSelectedCount (_v6_multiplicities _v5_position) _v12_leftCopies _v13_rightCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v10_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v10_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v9_leftEarlier))))) _v14_wordCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v10_rightEarlier)))) (And.left (And.right (And.right ((And.left (PSigma.snd _v4_recipe)) _v9_leftEarlier)))) (And.left
    (And.right (And.right (And.right ((And.left (PSigma.snd _v4_recipe)) _v10_rightEarlier)))))) (And.left (And.right (And.right
    (And.right _v35_midpointData))))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
